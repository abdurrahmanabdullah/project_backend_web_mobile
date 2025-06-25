import {
  EventSubscriber,
  EntitySubscriberInterface,
  InsertEvent,
  UpdateEvent,
} from 'typeorm';

import { Setting } from './setting.entity';

@EventSubscriber()
export class SettingEntitySubscriber
  implements EntitySubscriberInterface<Setting>
{
  beforeInsert(event: InsertEvent<Setting>) {
    event.entity.created_at = new Date();
    event.entity.updated_at = new Date();
  }

  beforeUpdate(event: UpdateEvent<Setting>) {
    event.entity.updated_at = new Date();
  }
}
