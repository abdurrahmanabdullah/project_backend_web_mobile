import {
  EventSubscriber,
  EntitySubscriberInterface,
  InsertEvent,
  UpdateEvent,
} from 'typeorm';

import { Holiday } from './holiday.entity';

@EventSubscriber()
export class HolidayEntitySubscriber
  implements EntitySubscriberInterface<Holiday>
{
  beforeInsert(event: InsertEvent<Holiday>) {
    event.entity.created_at = new Date();
    event.entity.updated_at = new Date();
  }

  beforeUpdate(event: UpdateEvent<Holiday>) {
    event.entity.updated_at = new Date();
  }
}
