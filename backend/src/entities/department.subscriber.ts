import {
  EventSubscriber,
  EntitySubscriberInterface,
  InsertEvent,
  UpdateEvent,
} from 'typeorm';
import { Designation } from './designation.entity';
import { User } from './user.entity';
import { Department } from './department.entity';

@EventSubscriber()
export class DepartmentEntitySubscriber
  implements EntitySubscriberInterface<Department>
{
  beforeInsert(event: InsertEvent<Department>) {
    event.entity.created_at = new Date();
    event.entity.updated_at = new Date();
  }

  beforeUpdate(event: UpdateEvent<Department>) {
    event.entity.updated_at = new Date();
  }
}
