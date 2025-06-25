import {
  EventSubscriber,
  EntitySubscriberInterface,
  InsertEvent,
  UpdateEvent,
} from 'typeorm';
import { LateApplication } from './late-application.entity';
import { Status } from './status.entity';

@EventSubscriber()
export class StatusEntitySubscriber
  implements EntitySubscriberInterface<Status>
{
  beforeInsert(event: InsertEvent<Status>) {
    event.entity.created_at = new Date();
    event.entity.updated_at = new Date();
  }

  beforeUpdate(event: UpdateEvent<Status>) {
    event.entity.updated_at = new Date();
  }
}
