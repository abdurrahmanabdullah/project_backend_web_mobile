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
import { DailyAttendance } from './daily-attendance.entity';
import { LateApplication } from './late-application.entity';
import { AppNotification } from './app-notification.entity';
import { Department } from './department.entity';
import { Designation } from './designation.entity';
import { WorkSchedule } from './work-schedule.entity';

@Entity('users')
export class User {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  @Column()
  name: string;

  @Column({ nullable: true })
  first_name: string;

  @Column({ nullable: true })
  last_name: string;

  @Column({ unique: true })
  username: string;

  @Column({ unique: true })
  email: string;

  @Column({ unique: true, nullable: true })
  phone: string;

  @Column({ nullable: true })
  password: string;

  @Column({ default: 'user' })
  role: string;

  @Column({ nullable: true })
  image: string;

  @Column({ type: 'text', nullable: true })
  bio: string;

  @Column({ default: true })
  is_active: boolean;

  @Column({ default: false })
  email_verified: boolean;

  @Column({ nullable: true })
  email_verified_at: Date;

  @Column({ nullable: true })
  email_verification_token: string;

  @Column({ nullable: true })
  reset_password_token: string;

  @Column({ nullable: true })
  refresh_token: string;

  @Column({ nullable: true })
  country_code: string;

  @Column({ nullable: true })
  language: string;

  @Column({ nullable: true })
  timezone: string;

  @Column({ type: 'uuid', nullable: true })
  work_schedule_id: string;

  @CreateDateColumn()
  created_at: Date;

  @UpdateDateColumn()
  updated_at: Date;

  @DeleteDateColumn()
  deleted_at: Date;

  @OneToMany(() => DailyAttendance, (dailyAttendance) => dailyAttendance.user)
  dailyAttendances: DailyAttendance[];

  @OneToMany(() => LateApplication, (lateApplication) => lateApplication.user)
  lateApplications: LateApplication[];

  @OneToMany(() => AppNotification, (appNotification) => appNotification.user)
  appNotifications: AppNotification[];

  @ManyToOne(() => Department, (department) => department.users)
  @JoinColumn({ name: 'department_id' })
  department: Department;

  @ManyToOne(() => Designation, (designation) => designation.users)
  @JoinColumn({ name: 'designation_id' })
  designation: Designation;

  @ManyToOne(() => WorkSchedule, (workSchedule) => workSchedule.users)
  @JoinColumn({ name: 'work_schedule_id' })
  workSchedule: WorkSchedule;
}
