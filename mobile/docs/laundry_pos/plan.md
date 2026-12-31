# Laundry POS: database and folder plan

Proposal to approve before the POS features are written. The database is in
[schema.sql](schema.sql).

## 1. The parts

| Part | Built with | Who uses it |
|---|---|---|
| Mobile POS (`mobile/`) | Flutter, SQLite on the phone | Salesmen |
| Web admin (`web_admin/`, new) | Next.js, exported as static files | Admin, shop, factory |
| Tracking page (in `web_admin/`) | Same site, `/track/` | Customers, no login |
| Backend | Supabase: PostgreSQL, login, live updates | Both apps |

There is no server of our own to pay for or look after. The apps talk to
Supabase, and the database itself checks who may do what.

## 2. Database

| Table | Holds |
|---|---|
| `users` | Staff and their role |
| `customers` | Name, phone, address |
| `services` | Price list: garment + Wash / Iron / Dry Clean |
| `orders` | Order code, customer, salesman, totals, status, dates |
| `order_items` | One row per cloth: tag, price, status, where it is |
| `inventory_transfers` | One handover: expected, received, mismatch, who checked |
| `payments` | Every amount collected: cash, bKash or Nagad |
| `inventory_transfer_items` *(added)* | Which clothes were in a handover, so we know **which** one is missing |
| `item_history` *(added)* | Every status change. Apps cannot edit or delete it |

### Where it differs from the specification

| Specification | Here | Why |
|---|---|---|
| Code `#L-1045` | Stored as `L-1045`, shown with `#` | `#` breaks web links |
| `/track/:order_code` | The link also has a secret, `/track/?o=L-1045&k=...` | Codes are easy to guess, so anyone could read other orders |
| `payment_method` on the order | Only on `payments` | One order can be paid partly in cash and partly by bKash |
| `IN_FACTORY`, `RETURNED_TO_SHOP` | Order status, plus a `location` on every cloth | One order can be in two places at once |

### Rules the database applies

- **Order status** follows from its clothes. Nobody sets it by hand.
- Clothes count as **ready** when they are finished *and* back from the factory.
- **Missing or damaged** clothes need a note and do not hold back the others.
- A cloth sent but not counted on arrival becomes `MISSING` automatically.
- Nobody can collect more than the amount due.
- A salesman sees only their own orders, clothes and payments.

## 3. Working offline

1. The phone saves the order in SQLite first. The salesman never waits.
2. The same step adds a row to an `outbox` table: which function to call, with
   what data.
3. When there is internet, the outbox is sent in order, oldest first.
4. The phone makes all ids itself, so sending something twice is harmless.
5. **Order codes:** each phone reserves 50 codes while online and uses them
   offline. Numbers stay unique, but orders are not numbered strictly by time.

A failed row stays in the outbox and is shown to the salesman with the reason.
Handovers between two people need internet, because both must see the same count.

## 4. Mobile folders

Same structure as today: every feature has `data`, `domain` and `presentation`.

```
mobile/lib/
  main.dart, app.dart
  flavor/                 dev (with Chucker) and prod
  route/  theme/          as today
  core/
    common/               shared models and widgets
    di/                   dependency setup
    network/              Supabase client
    local_storage/        SQLite database and tables          (new)
    sync/                 outbox, sending, online check       (new)
    printing/             58 mm receipt, Bangla as an image   (new)
  features/
    auth/                 login
    customers/            search and add
    pickup/               1. icon-based order builder
    receipt/              2. preview, print, WhatsApp
    deliveries/           3. ready orders and due amounts
    my_stock/             4. clothes carried, cash of the day
    scanner/              5. QR scan, handover count
    settings/             printer, sync status, log out
```

Bottom bar: **Pickup, Deliveries, Scan, My stock**.

### What happens to today's `laundry` screens

| Today | Becomes |
|---|---|
| New order, customers, receipt | `pickup`, `customers`, `receipt` |
| Orders, payments, tags | `deliveries`; tags are made automatically |
| Salesman dashboard | `my_stock` |
| Count arrivals | `scanner`, and the web admin |
| Shop, factory, incidents, admin | Move to the web admin, then leave the app |
| Tracking | Public web page, then leaves the app |

The dummy screens stay until their replacement works.

### New packages

| Package | For |
|---|---|
| `supabase_flutter` | Login and data |
| `sqflite` | Offline storage |
| `mobile_scanner` | QR scanner |
| `qr_flutter` | QR code in the receipt preview |
| `print_bluetooth_thermal`, `esc_pos_utils_plus` | Printer |
| `url_launcher` | WhatsApp and SMS |
| `uuid`, `connectivity_plus` | Ids and online check |

## 5. Web admin folders

```
web_admin/src/
  app/
    login/
    (admin)/
      page.tsx            1. overview
      handovers/          2. shop and factory, mismatches
      incidents/          3. missing and damaged
      salesmen/           4. orders, stock, cash
      orders/  customers/  services/  users/
    track/                5. public tracking page
  features/               one folder per screen: queries, components
  components/ui/          table, form, badge, dialog
  lib/                    Supabase client, types made from the schema
```

## 6. Order of work

1. Supabase project, schema, first admin; login in the mobile app
2. SQLite, outbox, customers, order builder
3. Receipt, Bluetooth printer, WhatsApp
4. Web admin: handovers, missing and damaged, overview
5. Mobile: scanner, deliveries, payments, my stock and cash
6. Web admin: salesman report; tracking page

The app can be tried on a phone after each step. Step 3 needs your real printer,
because printers differ.

## 7. What "free" really means

Check the current terms before going live; providers change them.

- **Supabase free tier** pauses a project that nobody uses for about a week, and
  has no automatic backups. The admin should export the data regularly.
- **Vercel's free plan** is for non-commercial use, so a shop should not rely on
  it. Netlify, Cloudflare Pages and Firebase Hosting are the alternatives.
- **WhatsApp links** open a filled-in message. The salesman still taps Send.
- **bKash and Nagad** are only recorded here. The app does not check that the
  money arrived.

## 8. Questions

1. **Backend:** Supabase as described here, or keep the Laravel and MySQL backend
   you already have? Laravel needs hosting, which usually costs money each month.
2. **Earlier charges:** the first specification had 200 TK damage, 20 TK Friday
   and 70 TK pick-up/drop-off charges. This one has none, so the schema has none.
   Are they gone?
3. **Missing clothes:** does the customer still pay for washing them? For now the
   total does not change.
4. **Prices** in `schema.sql` are examples. What are the real ones?
5. **Shops and factories:** the schema assumes one of each. Is that right?
