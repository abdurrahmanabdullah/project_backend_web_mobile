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
import { AdminWorkScheduleService } from './admin-work-schedule.service';
import { WorkScheduleIndexDto } from './dtos/work-schedule-index-dto.dto';

@Controller()
@UseGuards(JwtAuthGuard)
export class AdminWorkScheduleController {
  constructor(
    private readonly adminWorkScheduleService: AdminWorkScheduleService,
  ) {}

  @Get('/admin/work-schedules')
  async index(
    @GetUser('id') userId: string,
    @Body() dto: WorkScheduleIndexDto,
  ) {
    try {
      const workSchedules = await this.adminWorkScheduleService.index(
        userId,
        dto,
      );
      return workSchedules;
    } catch (error) {
      throw error;
    }
  }

  @Delete('/admin/work-schedules/:id')
  async delete(@GetUser('id') userId: string, @Param('id') id: string) {
    try {
      const workSchedule = await this.adminWorkScheduleService.delete(
        userId,
        id,
      );
      return workSchedule;
    } catch (error) {
      throw error;
    }
  }
}
