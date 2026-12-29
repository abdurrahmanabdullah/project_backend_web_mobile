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
import {
  ApiEditForm,
  ApiProtected,
  ApiUpdate,
} from '@/common/swagger/api-docs.decorators';
import { examples } from '@/common/swagger/examples';
import { AdminWorkScheduleEditService } from './admin-work-schedule-edit.service';
import { WorkScheduleEditDto } from './dtos/work-schedule-edit-dto.dto';

@ApiProtected('Admin / Work schedules')
@Controller()
@UseGuards(JwtAuthGuard)
export class AdminWorkScheduleEditController {
  constructor(
    private readonly adminWorkScheduleEditService: AdminWorkScheduleEditService,
  ) {}

  @Get('/admin/work-schedules/edit/:id')
  @ApiEditForm('work schedule', examples.workSchedule.form)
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
  @ApiUpdate('work schedule')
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
