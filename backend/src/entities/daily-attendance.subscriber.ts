import {
  EventSubscriber,
  EntitySubscriberInterface,
  InsertEvent,
  UpdateEvent,
} from 'typeorm';
import { User } from './user.entity';
import { DailyAttendance } from './daily-attendance.entity';

@EventSubscriber()
export class DailyAttendanceEntitySubscriber
  implements EntitySubscriberInterface<DailyAttendance>
{
  beforeInsert(event: InsertEvent<DailyAttendance>) {
    event.entity.created_at = new Date();
    event.entity.updated_at = new Date();
  }

  beforeUpdate(event: UpdateEvent<DailyAttendance>) {
    event.entity.updated_at = new Date();
  }
}
