import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { DashboardController } from './dashboard.controller';
import { DashboardService } from './dashboard.service';
import { Department } from '@/entities/department.entity';
import { User } from '@/entities/user.entity';
import { Holiday } from '@/entities/holiday.entity';
import { DailyAttendance } from '@/entities/daily-attendance.entity';

@Module({
  imports: [
    TypeOrmModule.forFeature([Department, User, Holiday, DailyAttendance]),
  ],
  controllers: [DashboardController],
  providers: [DashboardService],
  exports: [DashboardService],
})
export class AdminDashboardModule {}
