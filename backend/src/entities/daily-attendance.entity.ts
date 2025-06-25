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
import { User } from './user.entity';

@Entity('daily_attendances')
export class DailyAttendance {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  @Column({ type: 'uuid' })
  user_id: string;

  @Column()
  date: string;

  @Column()
  status: string;

  @Column({ nullable: true })
  check_in_time: string;

  @Column({ nullable: true })
  check_out_time: string;

  @CreateDateColumn()
  created_at: Date;

  @UpdateDateColumn()
  updated_at: Date;

  @DeleteDateColumn()
  deleted_at: Date;

  @ManyToOne(() => User, (user) => user.dailyAttendances)
  @JoinColumn({ name: 'user_id' })
  user: User;
}
