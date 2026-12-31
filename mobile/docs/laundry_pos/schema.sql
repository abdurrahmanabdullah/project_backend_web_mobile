-- Laundry POS: database schema for Supabase (PostgreSQL 15 or newer).
-- Run once on a new project: Supabase > SQL Editor > paste > Run.
--
-- How it works
--   * The phone creates every id (uuid) itself, so orders can be made offline
--     and sent again without making duplicates.
--   * Apps read the tables directly, but change orders, clothes and handovers
--     only through the functions in section 5. Each one is all-or-nothing.
--   * Totals, amounts due and order status are worked out by triggers.

begin;

-- 1. Types --------------------------------------------------------------------

create type user_role as enum ('ADMIN', 'SHOP_STAFF', 'FACTORY_STAFF', 'SALESMAN');
create type service_type as enum ('WASH', 'IRON', 'DRY_CLEAN');
create type order_status as enum ('PICKED_UP', 'AT_SHOP', 'IN_FACTORY',
  'PARTIALLY_READY', 'READY', 'PARTIALLY_DELIVERED', 'DELIVERED', 'CANCELLED');
create type item_status as enum ('PENDING', 'WASHING', 'IRONING', 'READY',
  'DELIVERED', 'MISSING', 'DAMAGED');
create type item_location as enum ('SALESMAN', 'SHOP', 'FACTORY', 'CUSTOMER');
create type payment_method as enum ('CASH', 'BKASH', 'NAGAD');

-- 2. Tables -------------------------------------------------------------------

-- One row per Supabase login. The admin adds staff; there is no public sign-up.
create table users (
  id         uuid primary key references auth.users (id),
  name       text not null check (name <> ''),
  phone      text,
  role       user_role not null,
  is_active  boolean not null default true,
  created_at timestamptz not null default now()
);

create table customers (
  id         uuid primary key,
  name       text not null check (name <> ''),
  phone      text not null check (phone ~ '^01[0-9]{9}$'),
  address    text not null default '',
  created_by uuid references users (id) default auth.uid(),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
-- Not unique: two phones may add the same customer while offline.
create index customers_phone_idx on customers (phone);

-- Price list, for example Shirt + WASH = 30.
create table services (
  id           uuid primary key default gen_random_uuid(),
  garment_name text not null check (garment_name <> ''),
  icon         text not null default 'checkroom',
  service_type service_type not null,
  unit_price   numeric(10, 2) not null check (unit_price >= 0),
  is_active    boolean not null default true,
  sort_order   int not null default 0,
  unique (garment_name, service_type)
);

create table orders (
  id             uuid primary key,
  order_code     text not null unique check (order_code ~ '^L-[0-9]+$'),
  tracking_token text not null check (length(tracking_token) >= 12),
  customer_id    uuid not null references customers (id),
  salesman_id    uuid not null references users (id),
  total_amount   numeric(10, 2) not null default 0,
  paid_amount    numeric(10, 2) not null default 0,
  due_amount     numeric(10, 2) generated always as (total_amount - paid_amount) stored,
  status         order_status not null default 'PICKED_UP',
  pickup_date    timestamptz not null,
  delivery_date  date not null,
  note           text not null default '',
  created_at     timestamptz not null default now(),
  updated_at     timestamptz not null default now()
);
create index orders_customer_idx on orders (customer_id);
create index orders_salesman_idx on orders (salesman_id, status);
create index orders_pickup_idx on orders (pickup_date);

-- One row per single piece of clothing.
create table order_items (
  id         uuid primary key,
  order_id   uuid not null references orders (id),
  service_id uuid not null references services (id),
  tag_code   text not null unique,
  -- The price on the printed receipt, so later price changes do not matter.
  unit_price numeric(10, 2) not null check (unit_price >= 0),
  item_status item_status not null default 'PENDING',
  location   item_location not null default 'SALESMAN',
  damage_or_missing_note text not null default '',
  updated_at timestamptz not null default now(),
  check (item_status not in ('MISSING', 'DAMAGED') or damage_or_missing_note <> '')
);
create index order_items_order_idx on order_items (order_id);
create index order_items_stock_idx on order_items (location, item_status);

-- Every status and location change. Only the trigger below can write to it.
create table item_history (
  id          bigint generated always as identity primary key,
  item_id     uuid not null references order_items (id),
  item_status item_status not null,
  location    item_location not null,
  note        text not null default '',
  changed_by  uuid references users (id),
  changed_at  timestamptz not null default now()
);
create index item_history_item_idx on item_history (item_id, id);

create table inventory_transfers (
  id             uuid primary key,
  from_location  item_location not null,
  to_location    item_location not null,
  -- Who carries the clothes from or to the shop.
  salesman_id    uuid references users (id),
  expected_count int not null check (expected_count > 0),
  received_count int check (received_count between 0 and expected_count),
  mismatch_count int generated always as (expected_count - received_count) stored,
  sent_by        uuid not null references users (id),
  sent_at        timestamptz not null default now(),
  verified_by    uuid references users (id),
  verified_at    timestamptz,
  check ((from_location, to_location) in (('SALESMAN', 'SHOP'), ('SHOP', 'FACTORY'),
                                          ('FACTORY', 'SHOP'), ('SHOP', 'SALESMAN'))),
  check ((received_count is null) = (verified_at is null))
);
create index inventory_transfers_open_idx on inventory_transfers (sent_at)
  where verified_at is null;

create table inventory_transfer_items (
  transfer_id uuid not null references inventory_transfers (id),
  item_id     uuid not null references order_items (id),
  is_received boolean not null default false,
  primary key (transfer_id, item_id)
);
create index inventory_transfer_items_item_idx on inventory_transfer_items (item_id);

create table payments (
  id          uuid primary key,
  order_id    uuid not null references orders (id),
  salesman_id uuid not null references users (id),
  amount      numeric(10, 2) not null check (amount > 0),
  method      payment_method not null,
  paid_at     timestamptz not null,
  created_at  timestamptz not null default now()
);
create index payments_order_idx on payments (order_id);
create index payments_salesman_idx on payments (salesman_id, paid_at);

-- 3. Automatic totals, status and history --------------------------------------

create function set_updated_at() returns trigger
language plpgsql set search_path = public as $$
begin
  new.updated_at := now();
  return new;
end $$;

create trigger customers_updated before update on customers
  for each row execute function set_updated_at();
create trigger orders_updated before update on orders
  for each row execute function set_updated_at();
create trigger order_items_updated before update on order_items
  for each row execute function set_updated_at();

-- Missing and damaged clothes do not hold back the rest of the order.
-- Clothes count as ready once they are finished and back from the factory.
create function refresh_order(p_order_id uuid) returns void
language sql security definer set search_path = public as $$
  update orders o
  set total_amount = s.total,
      status = case
        when o.status = 'CANCELLED' or s.active = 0 then o.status
        when s.delivered = s.active then 'DELIVERED'
        when s.delivered > 0 then 'PARTIALLY_DELIVERED'
        when s.ready = s.active then 'READY'
        when s.ready > 0 then 'PARTIALLY_READY'
        when s.in_factory > 0 then 'IN_FACTORY'
        when s.in_shop > 0 then 'AT_SHOP'
        else 'PICKED_UP'
      end::order_status
  from (
    select coalesce(sum(unit_price), 0) as total,
           count(*) filter (where is_active) as active,
           count(*) filter (where item_status = 'DELIVERED') as delivered,
           count(*) filter (where item_status = 'READY' and location <> 'FACTORY') as ready,
           count(*) filter (where is_active and location = 'FACTORY') as in_factory,
           count(*) filter (where is_active and location = 'SHOP') as in_shop
    from (select *, item_status not in ('MISSING', 'DAMAGED') as is_active
          from order_items where order_id = p_order_id) items
  ) s
  where o.id = p_order_id
$$;

create function on_item_change() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  if tg_op = 'INSERT' or (old.item_status, old.location) is distinct from
                         (new.item_status, new.location) then
    insert into item_history (item_id, item_status, location, note, changed_by)
    values (new.id, new.item_status, new.location, new.damage_or_missing_note, auth.uid());
    perform refresh_order(new.order_id);
  end if;
  return null;
end $$;

create trigger order_items_changed after insert or update on order_items
  for each row execute function on_item_change();

create function on_payment() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  update orders set paid_amount = paid_amount + new.amount
  where id = new.order_id and paid_amount + new.amount <= total_amount;
  if not found then
    raise exception 'The payment is more than the amount due';
  end if;
  return null;
end $$;

create trigger payments_added after insert on payments
  for each row execute function on_payment();

-- 4. Who is asking -------------------------------------------------------------

create function my_role() returns user_role
language sql stable security definer set search_path = public as $$
  select role from users where id = auth.uid() and is_active
$$;

create function owns_order(p_order_id uuid) returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select from orders where id = p_order_id and salesman_id = auth.uid())
$$;

-- Admins may do everything, others only where they work.
create function works_at(p_location item_location) returns boolean
language sql stable security definer set search_path = public as $$
  select coalesce(my_role() = 'ADMIN' or case p_location
    when 'SALESMAN' then my_role() = 'SALESMAN'
    when 'SHOP' then my_role() = 'SHOP_STAFF'
    when 'FACTORY' then my_role() = 'FACTORY_STAFF'
    else false
  end, false)
$$;

-- 5. Functions the apps call ----------------------------------------------------

create sequence order_code_seq start 1001;

-- A phone keeps a stock of codes, so it can number orders while offline.
create function reserve_order_codes(p_count int) returns setof text
language plpgsql security definer set search_path = public as $$
begin
  if not works_at('SALESMAN') then raise exception 'Not allowed'; end if;
  if p_count not between 1 and 100 then raise exception 'Ask for 1 to 100 codes'; end if;
  return query select 'L-' || nextval('order_code_seq') from generate_series(1, p_count);
end $$;

-- Saves an order with its clothes. Sending the same order again does nothing.
-- p_items: [{"id", "service_id", "unit_price"}], one object per cloth.
create function create_order(
  p_id uuid, p_order_code text, p_tracking_token text, p_customer_id uuid,
  p_pickup_date timestamptz, p_delivery_date date, p_items jsonb, p_note text default ''
) returns void
language plpgsql security definer set search_path = public as $$
begin
  if not works_at('SALESMAN') then raise exception 'Not allowed'; end if;
  if coalesce(jsonb_array_length(p_items), 0) = 0 then
    raise exception 'An order needs at least one cloth';
  end if;
  if owns_order(p_id) then return; end if;

  insert into orders (id, order_code, tracking_token, customer_id, salesman_id,
                      pickup_date, delivery_date, note)
  values (p_id, p_order_code, p_tracking_token, p_customer_id, auth.uid(),
          p_pickup_date, p_delivery_date, p_note);

  insert into order_items (id, order_id, service_id, unit_price, tag_code)
  select (item ->> 'id')::uuid, p_id, (item ->> 'service_id')::uuid,
         (item ->> 'unit_price')::numeric, p_order_code || '-' || number
  from jsonb_array_elements(p_items) with ordinality as list (item, number);
end $$;

-- Sends clothes to the next place. They stay in the old stock until counted.
create function create_transfer(
  p_id uuid, p_from item_location, p_to item_location, p_item_ids uuid[],
  p_salesman_id uuid default null
) returns void
language plpgsql security definer set search_path = public as $$
declare
  v_ids uuid[] := array(select distinct unnest(p_item_ids));
begin
  if not works_at(p_from) then raise exception 'Not allowed'; end if;
  if exists (select from inventory_transfers where id = p_id) then return; end if;

  perform from order_items where id = any (v_ids) order by id for update;
  if (select count(*) from order_items i
      where i.id = any (v_ids) and i.location = p_from
        and i.item_status not in ('MISSING', 'DELIVERED')
        and (my_role() <> 'SALESMAN' or owns_order(i.order_id))
        and not exists (select from inventory_transfer_items ti
                        join inventory_transfers t on t.id = ti.transfer_id
                        where ti.item_id = i.id and t.verified_at is null)
     ) <> cardinality(v_ids) then
    raise exception 'Some clothes are not here or are already on the way';
  end if;

  insert into inventory_transfers
    (id, from_location, to_location, salesman_id, expected_count, sent_by)
  values (p_id, p_from, p_to,
          case when my_role() = 'SALESMAN' then auth.uid() else p_salesman_id end,
          cardinality(v_ids), auth.uid());
  insert into inventory_transfer_items (transfer_id, item_id)
  select p_id, unnest(v_ids);
end $$;

-- Counts clothes in. Whatever was sent but not scanned becomes MISSING.
create function receive_transfer(p_id uuid, p_received_ids uuid[]) returns void
language plpgsql security definer set search_path = public as $$
declare
  v_transfer inventory_transfers;
begin
  select * into v_transfer from inventory_transfers where id = p_id for update;
  if not found or not works_at(v_transfer.to_location)
     or (my_role() = 'SALESMAN' and v_transfer.salesman_id is distinct from auth.uid()) then
    raise exception 'Not allowed';
  end if;
  if v_transfer.verified_at is not null then return; end if;

  update inventory_transfer_items set is_received = true
  where transfer_id = p_id and item_id = any (p_received_ids);

  update inventory_transfers
  set received_count = (select count(*) from inventory_transfer_items
                        where transfer_id = p_id and is_received),
      verified_by = auth.uid(), verified_at = now()
  where id = p_id;

  update order_items i
  set location = case when ti.is_received then v_transfer.to_location else i.location end,
      item_status = case when ti.is_received then i.item_status else 'MISSING' end,
      damage_or_missing_note = case when ti.is_received then i.damage_or_missing_note
        else 'Not in the handover from ' || v_transfer.from_location
             || ' to ' || v_transfer.to_location end
  from inventory_transfer_items ti
  where ti.transfer_id = p_id and ti.item_id = i.id;
end $$;

-- Washing, ironing, ready, missing, damaged, or found again.
create function set_item_status(p_item_ids uuid[], p_status item_status, p_note text default '')
returns void
language plpgsql security definer set search_path = public as $$
begin
  if p_status = 'DELIVERED' then raise exception 'Use deliver_items'; end if;
  if p_status in ('MISSING', 'DAMAGED') and trim(p_note) = '' then
    raise exception 'Enter what happened';
  end if;
  if exists (select from unnest(p_item_ids) as wanted (id)
             left join order_items i on i.id = wanted.id
             where i.id is null or i.item_status = 'DELIVERED'
                or not works_at(i.location)
                or (my_role() = 'SALESMAN' and not owns_order(i.order_id))) then
    raise exception 'Not allowed';
  end if;
  update order_items set item_status = p_status, damage_or_missing_note = trim(p_note)
  where id = any (p_item_ids);
end $$;

create function deliver_items(p_order_id uuid, p_item_ids uuid[]) returns void
language plpgsql security definer set search_path = public as $$
begin
  if not works_at('SALESMAN') or (my_role() = 'SALESMAN' and not owns_order(p_order_id)) then
    raise exception 'Not allowed';
  end if;
  if exists (select from unnest(p_item_ids) as wanted (id)
             left join order_items i on i.id = wanted.id and i.order_id = p_order_id
             where i.id is null or not (i.item_status = 'DELIVERED'
               or (i.item_status in ('READY', 'DAMAGED') and i.location = 'SALESMAN'))) then
    raise exception 'Only finished clothes that you carry can be delivered';
  end if;
  update order_items set item_status = 'DELIVERED', location = 'CUSTOMER'
  where id = any (p_item_ids) and item_status <> 'DELIVERED';
end $$;

-- Sending the same payment again does nothing.
create function add_payment(p_id uuid, p_order_id uuid, p_amount numeric,
                            p_method payment_method, p_paid_at timestamptz) returns void
language plpgsql security definer set search_path = public as $$
begin
  if not works_at('SALESMAN') or (my_role() = 'SALESMAN' and not owns_order(p_order_id)) then
    raise exception 'Not allowed';
  end if;
  insert into payments (id, order_id, salesman_id, amount, method, paid_at)
  values (p_id, p_order_id, auth.uid(), p_amount, p_method, p_paid_at)
  on conflict (id) do nothing;
end $$;

create function cancel_order(p_order_id uuid) returns void
language plpgsql security definer set search_path = public as $$
begin
  if my_role() is distinct from 'ADMIN' then raise exception 'Not allowed'; end if;
  update orders set status = 'CANCELLED' where id = p_order_id;
end $$;

-- Public tracking page. Needs the code and the secret from the link, because
-- codes are easy to guess. Returns no name, phone number or address.
create function track_order(p_order_code text, p_token text) returns jsonb
language sql stable security definer set search_path = public as $$
  select jsonb_build_object(
    'order_code', o.order_code, 'status', o.status,
    'pickup_date', o.pickup_date, 'delivery_date', o.delivery_date,
    'total_amount', o.total_amount, 'paid_amount', o.paid_amount, 'due_amount', o.due_amount,
    'items', (select jsonb_agg(jsonb_build_object(
                'garment', s.garment_name, 'service', s.service_type,
                'status', i.item_status) order by length(i.tag_code), i.tag_code)
              from order_items i join services s on s.id = i.service_id
              where i.order_id = o.id))
  from orders o
  where o.order_code = p_order_code and o.tracking_token = p_token
$$;

-- 6. Reports ---------------------------------------------------------------------

create view stock_report with (security_invoker = true) as
  select o.salesman_id, i.location, i.item_status, count(*) as clothes
  from order_items i join orders o on o.id = i.order_id
  where o.status <> 'CANCELLED'
  group by o.salesman_id, i.location, i.item_status;

create view salesman_cash_report with (security_invoker = true) as
  select salesman_id, (paid_at at time zone 'Asia/Dhaka')::date as day, method,
         count(*) as payments, sum(amount) as amount
  from payments
  group by salesman_id, day, method;

-- 7. Access rules ------------------------------------------------------------------

alter table users enable row level security;
alter table customers enable row level security;
alter table services enable row level security;
alter table orders enable row level security;
alter table order_items enable row level security;
alter table item_history enable row level security;
alter table inventory_transfers enable row level security;
alter table inventory_transfer_items enable row level security;
alter table payments enable row level security;

-- Supabase gives new tables and functions to everyone. Start from nothing.
revoke all on all tables in schema public from anon, authenticated;
revoke all on all sequences in schema public from anon, authenticated;
revoke execute on all functions in schema public from public, anon, authenticated;

grant usage on schema public to anon, authenticated;
grant select on all tables in schema public to authenticated;
grant insert, update on users, services to authenticated;
grant insert (id, name, phone, address), update (name, phone, address)
  on customers to authenticated;
grant execute on function
  my_role, owns_order, works_at, reserve_order_codes, create_order, create_transfer,
  receive_transfer, set_item_status, deliver_items, add_payment, cancel_order
  to authenticated;
grant execute on function track_order to anon, authenticated;

create policy staff_read on users for select using (my_role() is not null);
create policy admin_insert on users for insert with check (my_role() = 'ADMIN');
create policy admin_update on users for update using (my_role() = 'ADMIN');

create policy staff_read on services for select using (my_role() is not null);
create policy admin_insert on services for insert with check (my_role() = 'ADMIN');
create policy admin_update on services for update using (my_role() = 'ADMIN');

create policy staff_read on customers for select using (my_role() is not null);
create policy seller_insert on customers for insert
  with check (my_role() in ('ADMIN', 'SALESMAN'));
create policy seller_update on customers for update
  using (my_role() in ('ADMIN', 'SALESMAN'));

-- A salesman sees only their own orders; shop, factory and admin see all.
create policy read_orders on orders for select
  using (my_role() <> 'SALESMAN' or (my_role() = 'SALESMAN' and salesman_id = auth.uid()));
create policy read_items on order_items for select
  using (my_role() <> 'SALESMAN' or (my_role() = 'SALESMAN' and owns_order(order_id)));
create policy read_history on item_history for select
  using (exists (select from order_items i where i.id = item_id));
create policy read_transfers on inventory_transfers for select
  using (my_role() <> 'SALESMAN' or (my_role() = 'SALESMAN' and salesman_id = auth.uid()));
create policy read_transfer_items on inventory_transfer_items for select
  using (exists (select from inventory_transfers t where t.id = transfer_id));
create policy read_payments on payments for select
  using (my_role() = 'ADMIN' or (my_role() = 'SALESMAN' and salesman_id = auth.uid()));

-- Live updates, for example the missing and damaged alerts.
do $$ begin
  if exists (select from pg_publication where pubname = 'supabase_realtime') then
    alter publication supabase_realtime add table orders, order_items, inventory_transfers;
  end if;
end $$;

-- 8. Starting price list. These are examples: change them to the real prices. ---------

insert into services (garment_name, icon, service_type, unit_price, sort_order) values
  ('Shirt',     'checkroom', 'WASH',      30, 1),
  ('Shirt',     'checkroom', 'IRON',      15, 1),
  ('Shirt',     'checkroom', 'DRY_CLEAN', 60, 1),
  ('Pant',      'pant',      'WASH',      40, 2),
  ('Pant',      'pant',      'IRON',      15, 2),
  ('Pant',      'pant',      'DRY_CLEAN', 70, 2),
  ('Saree',     'saree',     'WASH',      100, 3),
  ('Saree',     'saree',     'IRON',      50, 3),
  ('Saree',     'saree',     'DRY_CLEAN', 180, 3),
  ('Bed Sheet', 'bed',       'WASH',      80, 4),
  ('Bed Sheet', 'bed',       'IRON',      30, 4);

commit;
