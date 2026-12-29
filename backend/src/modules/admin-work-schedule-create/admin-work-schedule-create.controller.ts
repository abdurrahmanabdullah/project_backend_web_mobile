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
  ApiCreate,
  ApiProtected,
  ApiRead,
} from '@/common/swagger/api-docs.decorators';
import { examples } from '@/common/swagger/examples';
import { AdminWorkScheduleCreateService } from './admin-work-schedule-create.service';
import { WorkScheduleCreateDto } from './dtos/work-schedule-create-dto.dto';

@ApiProtected('Admin / Work schedules')
@Controller()
@UseGuards(JwtAuthGuard)
export class AdminWorkScheduleCreateController {
  constructor(
    private readonly adminWorkScheduleCreateService: AdminWorkScheduleCreateService,
  ) {}

  @Get('/admin/work-schedules/create')
  @ApiRead('Get data for the create work schedule form', {}, 'Always empty.')
  async index(@GetUser('id') userId: string) {
    try {
      return {};
    } catch (error) {
      throw error;
    }
  }

  @Post('/admin/work-schedules/create')
  @ApiCreate('work schedule', examples.workSchedule.created)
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
