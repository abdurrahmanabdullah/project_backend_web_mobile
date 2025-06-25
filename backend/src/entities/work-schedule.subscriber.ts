import {
  EventSubscriber,
  EntitySubscriberInterface,
  InsertEvent,
  UpdateEvent,
} from 'typeorm';
import { User } from './user.entity';
import { WorkSchedule } from './work-schedule.entity';

@EventSubscriber()
export class WorkScheduleEntitySubscriber
  implements EntitySubscriberInterface<WorkSchedule>
{
  beforeInsert(event: InsertEvent<WorkSchedule>) {
    event.entity.created_at = new Date();
    event.entity.updated_at = new Date();
  }

  beforeUpdate(event: UpdateEvent<WorkSchedule>) {
    event.entity.updated_at = new Date();
  }
}
