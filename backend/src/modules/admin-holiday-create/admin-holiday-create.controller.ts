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
import { AdminHolidayCreateService } from './admin-holiday-create.service';
import { HolidayCreateDto } from './dtos/holiday-create-dto.dto';

@Controller()
@UseGuards(JwtAuthGuard)
export class AdminHolidayCreateController {
  constructor(
    private readonly adminHolidayCreateService: AdminHolidayCreateService,
  ) {}

  @Get('/admin/holidays/create')
  async index(@GetUser('id') userId: string) {
    try {
      return {};
    } catch (error) {
      throw error;
    }
  }

  @Post('/admin/holidays/create')
  async create(@GetUser('id') userId: string, @Body() dto: HolidayCreateDto) {
    try {
      const holiday = await this.adminHolidayCreateService.create(userId, dto);
      return holiday;
    } catch (error) {
      throw error;
    }
  }
}
