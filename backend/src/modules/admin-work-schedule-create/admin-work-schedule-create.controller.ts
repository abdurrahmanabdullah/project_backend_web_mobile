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
import { AdminWorkScheduleCreateService } from './admin-work-schedule-create.service';
import { WorkScheduleCreateDto } from './dtos/work-schedule-create-dto.dto';

@Controller()
@UseGuards(JwtAuthGuard)
export class AdminWorkScheduleCreateController {
  constructor(
    private readonly adminWorkScheduleCreateService: AdminWorkScheduleCreateService,
  ) {}

  @Get('/admin/work-schedules/create')
  async index(@GetUser('id') userId: string) {
    try {
      return {};
    } catch (error) {
      throw error;
    }
  }

  @Post('/admin/work-schedules/create')
  async create(
    @GetUser('id') userId: string,
    @Body() dto: WorkScheduleCreateDto,
  ) {
    try {
      const workSchedule = await this.adminWorkScheduleCreateService.create(
        userId,
        dto,
      );
      return workSchedule;
    } catch (error) {
      throw error;
    }
  }
}
