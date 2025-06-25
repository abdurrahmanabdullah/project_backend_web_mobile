import {
  EventSubscriber,
  EntitySubscriberInterface,
  InsertEvent,
  UpdateEvent,
} from 'typeorm';
import { User } from './user.entity';
import { LateApplication } from './late-application.entity';
import { AppNotification } from './app-notification.entity';

@EventSubscriber()
export class AppNotificationEntitySubscriber
  implements EntitySubscriberInterface<AppNotification>
{
  beforeInsert(event: InsertEvent<AppNotification>) {
    event.entity.created_at = new Date();
    event.entity.updated_at = new Date();
  }

  beforeUpdate(event: UpdateEvent<AppNotification>) {
    event.entity.updated_at = new Date();
  }
}
