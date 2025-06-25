import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { AdminHolidayController } from './admin-holiday.controller';
import { AdminHolidayService } from './admin-holiday.service';
import { Holiday } from '@/entities/holiday.entity';

@Module({
  imports: [TypeOrmModule.forFeature([Holiday])],
  controllers: [AdminHolidayController],
  providers: [AdminHolidayService],
  exports: [AdminHolidayService],
})
export class AdminAdminHolidayModule {}
