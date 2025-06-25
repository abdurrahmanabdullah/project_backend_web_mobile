import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { AdminAttendanceController } from './admin-attendance.controller';
import { AdminAttendanceService } from './admin-attendance.service';
import { DailyAttendance } from '@/entities/daily-attendance.entity';

@Module({
  imports: [TypeOrmModule.forFeature([DailyAttendance])],
  controllers: [AdminAttendanceController],
  providers: [AdminAttendanceService],
  exports: [AdminAttendanceService],
})
export class AdminAdminAttendanceModule {}
