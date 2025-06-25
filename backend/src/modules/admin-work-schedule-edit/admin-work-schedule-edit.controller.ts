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
import { AdminWorkScheduleEditService } from './admin-work-schedule-edit.service';
import { WorkScheduleEditDto } from './dtos/work-schedule-edit-dto.dto';

@Controller()
@UseGuards(JwtAuthGuard)
export class AdminWorkScheduleEditController {
  constructor(
    private readonly adminWorkScheduleEditService: AdminWorkScheduleEditService,
  ) {}

  @Get('/admin/work-schedules/edit/:id')
  async index(@GetUser('id') userId: string, @Param('id') id: string) {
    try {
      const workSchedule = await this.adminWorkScheduleEditService.index(
        userId,
        id,
      );
      return workSchedule;
    } catch (error) {
      throw error;
    }
  }

  @Put('/admin/work-schedules/edit/:id')
  async edit(
    @GetUser('id') userId: string,
    @Param('id') id: string,
    @Body() dto: WorkScheduleEditDto,
  ) {
    try {
      const workSchedule = await this.adminWorkScheduleEditService.edit(
        userId,
        id,
        dto,
      );
      return workSchedule;
    } catch (error) {
      throw error;
    }
  }
}
