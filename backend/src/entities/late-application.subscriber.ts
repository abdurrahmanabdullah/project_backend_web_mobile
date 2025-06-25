import {
  EventSubscriber,
  EntitySubscriberInterface,
  InsertEvent,
  UpdateEvent,
} from 'typeorm';
import { AppNotification } from './app-notification.entity';
import { User } from './user.entity';
import { Status } from './status.entity';
import { LateApplication } from './late-application.entity';

@EventSubscriber()
export class LateApplicationEntitySubscriber
  implements EntitySubscriberInterface<LateApplication>
{
  beforeInsert(event: InsertEvent<LateApplication>) {
    event.entity.created_at = new Date();
    event.entity.updated_at = new Date();
  }

  beforeUpdate(event: UpdateEvent<LateApplication>) {
    event.entity.updated_at = new Date();
  }
}
