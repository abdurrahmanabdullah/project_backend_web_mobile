import {
  Column,
  CreateDateColumn,
  Entity,
  PrimaryGeneratedColumn,
  UpdateDateColumn,
  DeleteDateColumn,
  OneToMany,
  ManyToOne,
  JoinColumn,
  JoinTable,
} from 'typeorm';
import { AppNotification } from './app-notification.entity';
import { User } from './user.entity';
import { Status } from './status.entity';

@Entity('late_applications')
export class LateApplication {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  @Column({ type: 'uuid' })
  user_id: string;

  @Column()
  date: string;

  @Column({ type: 'text' })
  reason: string;

  @Column({ type: 'uuid' })
  status_id: string;

  @CreateDateColumn()
  created_at: Date;

  @UpdateDateColumn()
  updated_at: Date;

  @DeleteDateColumn()
  deleted_at: Date;

  @OneToMany(
    () => AppNotification,
    (appNotification) => appNotification.lateApplication,
  )
  appNotifications: AppNotification[];

  @ManyToOne(() => User, (user) => user.lateApplications)
  @JoinColumn({ name: 'user_id' })
  user: User;

  @ManyToOne(() => Status, (status) => status.lateApplications)
  @JoinColumn({ name: 'status_id' })
  status: Status;
}
