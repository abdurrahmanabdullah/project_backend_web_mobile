import {
  Controller,
  Get,
  Post,
  Put,
  Delete,
  Body,
  Param,
  Query,
  UseGuards,
} from '@nestjs/common';
import { JwtAuthGuard } from '@/auth/guards/jwt-auth.guard';
import { GetUser } from '@/auth/decorators/get-user.decorator';
import { AdminHolidayService } from './admin-holiday.service';
import { HolidayIndexDto } from './dtos/holiday-index-dto.dto';

@Controller()
@UseGuards(JwtAuthGuard)
export class AdminHolidayController {
  constructor(private readonly adminHolidayService: AdminHolidayService) {}

  @Get('/admin/holidays')
  async index(@GetUser('id') userId: string, @Body() dto: HolidayIndexDto) {
    try {
      const holidays = await this.adminHolidayService.index(userId, dto);
      return holidays;
    } catch (error) {
      throw error;
    }
  }

  @Delete('/admin/holidays/:id')
  async delete(@GetUser('id') userId: string, @Param('id') id: string) {
    try {
      const holiday = await this.adminHolidayService.delete(userId, id);
      return holiday;
    } catch (error) {
      throw error;
    }
  }
}
