import {
  Column,
  CreateDateColumn,
  Entity,
  PrimaryGeneratedColumn,
  UpdateDateColumn,
  OneToMany,
  ManyToOne,
  JoinColumn,
  JoinTable,
} from 'typeorm';
import { User } from './user.entity';
import { LateApplication } from './late-application.entity';

@Entity('app_notifications')
export class AppNotification {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  @Column({ type: 'uuid' })
  user_id: string;

  @Column({ type: 'uuid', nullable: true })
  late_application_id: string;

  @Column()
  title: string;

  @Column({ type: 'text' })
  message: string;

  @Column()
  type: string;

  @Column({ default: false })
  is_read: string;

  @CreateDateColumn()
  created_at: Date;

  @UpdateDateColumn()
  updated_at: Date;

  @ManyToOne(() => User, (user) => user.appNotifications)
  @JoinColumn({ name: 'user_id' })
  user: User;

  @ManyToOne(
    () => LateApplication,
    (lateApplication) => lateApplication.appNotifications,
  )
  @JoinColumn({ name: 'late_application_id' })
  lateApplication: LateApplication;
}
