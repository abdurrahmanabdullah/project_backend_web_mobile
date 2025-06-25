import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { AdminHolidayCreateController } from './admin-holiday-create.controller';
import { AdminHolidayCreateService } from './admin-holiday-create.service';
import { Holiday } from '@/entities/holiday.entity';

@Module({
  imports: [TypeOrmModule.forFeature([Holiday])],
  controllers: [AdminHolidayCreateController],
  providers: [AdminHolidayCreateService],
  exports: [AdminHolidayCreateService],
})
export class AdminAdminHolidayCreateModule {}
