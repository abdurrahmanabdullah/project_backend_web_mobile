import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { AdminHolidayEditController } from './admin-holiday-edit.controller';
import { AdminHolidayEditService } from './admin-holiday-edit.service';
import { Holiday } from '@/entities/holiday.entity';

@Module({
  imports: [TypeOrmModule.forFeature([Holiday])],
  controllers: [AdminHolidayEditController],
  providers: [AdminHolidayEditService],
  exports: [AdminHolidayEditService],
})
export class AdminAdminHolidayEditModule {}
