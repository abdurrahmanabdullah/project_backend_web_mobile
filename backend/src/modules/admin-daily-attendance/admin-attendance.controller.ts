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
import { AdminAttendanceService } from './admin-attendance.service';
import { AttendanceIndexDto } from './dtos/attendance-index-dto.dto';

@Controller()
@UseGuards(JwtAuthGuard)
export class AdminAttendanceController {
  constructor(
    private readonly adminAttendanceService: AdminAttendanceService,
  ) {}

  @Get('/admin/attendances')
  async index(@GetUser('id') userId: string, @Body() dto: AttendanceIndexDto) {
    try {
      const attendances = await this.adminAttendanceService.index(userId, dto);
      return attendances;
    } catch (error) {
      throw error;
    }
  }

  @Delete('/admin/attendances/:id')
  async delete(@GetUser('id') userId: string, @Param('id') id: string) {
    try {
      const attendance = await this.adminAttendanceService.delete(userId, id);
      return attendance;
    } catch (error) {
      throw error;
    }
  }
}
