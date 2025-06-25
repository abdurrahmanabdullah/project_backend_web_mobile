import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { AdminWorkScheduleCreateController } from './admin-work-schedule-create.controller';
import { AdminWorkScheduleCreateService } from './admin-work-schedule-create.service';
import { WorkSchedule } from '@/entities/work-schedule.entity';

@Module({
  imports: [TypeOrmModule.forFeature([WorkSchedule])],
  controllers: [AdminWorkScheduleCreateController],
  providers: [AdminWorkScheduleCreateService],
  exports: [AdminWorkScheduleCreateService],
})
export class AdminAdminWorkScheduleCreateModule {}
