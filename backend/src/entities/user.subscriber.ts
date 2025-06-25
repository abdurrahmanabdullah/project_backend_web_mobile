import {
  EventSubscriber,
  EntitySubscriberInterface,
  InsertEvent,
  UpdateEvent,
} from 'typeorm';
import { DailyAttendance } from './daily-attendance.entity';
import { LateApplication } from './late-application.entity';
import { AppNotification } from './app-notification.entity';
import { Department } from './department.entity';
import { Designation } from './designation.entity';
import { WorkSchedule } from './work-schedule.entity';
import { User } from './user.entity';

@EventSubscriber()
export class UserEntitySubscriber implements EntitySubscriberInterface<User> {
  beforeInsert(event: InsertEvent<User>) {
    event.entity.created_at = new Date();
    event.entity.updated_at = new Date();
  }

  beforeUpdate(event: UpdateEvent<User>) {
    event.entity.updated_at = new Date();
  }
}
