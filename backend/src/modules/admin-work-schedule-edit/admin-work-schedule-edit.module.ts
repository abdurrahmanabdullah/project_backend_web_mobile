import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { AdminWorkScheduleEditController } from './admin-work-schedule-edit.controller';
import { AdminWorkScheduleEditService } from './admin-work-schedule-edit.service';
import { WorkSchedule } from '@/entities/work-schedule.entity';

@Module({
  imports: [TypeOrmModule.forFeature([WorkSchedule])],
  controllers: [AdminWorkScheduleEditController],
  providers: [AdminWorkScheduleEditService],
  exports: [AdminWorkScheduleEditService],
})
export class AdminAdminWorkScheduleEditModule {}
