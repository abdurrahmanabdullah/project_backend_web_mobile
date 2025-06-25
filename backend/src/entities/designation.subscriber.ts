import {
  EventSubscriber,
  EntitySubscriberInterface,
  InsertEvent,
  UpdateEvent,
} from 'typeorm';
import { User } from './user.entity';
import { Department } from './department.entity';
import { Designation } from './designation.entity';

@EventSubscriber()
export class DesignationEntitySubscriber
  implements EntitySubscriberInterface<Designation>
{
  beforeInsert(event: InsertEvent<Designation>) {
    event.entity.created_at = new Date();
    event.entity.updated_at = new Date();
  }

  beforeUpdate(event: UpdateEvent<Designation>) {
    event.entity.updated_at = new Date();
  }
}
