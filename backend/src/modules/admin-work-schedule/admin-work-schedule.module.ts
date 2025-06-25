import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { AdminWorkScheduleController } from './admin-work-schedule.controller';
import { AdminWorkScheduleService } from './admin-work-schedule.service';
import { WorkSchedule } from '@/entities/work-schedule.entity';

@Module({
  imports: [TypeOrmModule.forFeature([WorkSchedule])],
  controllers: [AdminWorkScheduleController],
  providers: [AdminWorkScheduleService],
  exports: [AdminWorkScheduleService],
})
export class AdminAdminWorkScheduleModule {}
