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
import { ListParams } from '@/common/decorators/list-params.decorator';
import {
  ApiList,
  ApiProtected,
  ApiRemove,
} from '@/common/swagger/api-docs.decorators';
import { examples } from '@/common/swagger/examples';
import { AdminAttendanceService } from './admin-attendance.service';
import { AttendanceIndexDto } from './dtos/attendance-index-dto.dto';

@ApiProtected('Admin / Attendances')
@Controller()
@UseGuards(JwtAuthGuard)
export class AdminAttendanceController {
  constructor(
    private readonly adminAttendanceService: AdminAttendanceService,
  ) {}

  @Get('/admin/attendances')
  @ApiList('attendance records', examples.attendance.list)
  async index(
    @GetUser('id') userId: string,
    @ListParams() dto: AttendanceIndexDto,
  ) {
    try {
      const attendances = await this.adminAttendanceService.index(userId, dto);
      return attendances;
    } catch (error) {
      throw error;
    }
  }

  @Delete('/admin/attendances/:id')
  @ApiRemove('attendance record', examples.attendance.removed)
  async delete(@GetUser('id') userId: string, @Param('id') id: string) {
    try {
      const attendance = await this.adminAttendanceService.delete(userId, id);
      return attendance;
    } catch (error) {
      throw error;
    }
  }
}
