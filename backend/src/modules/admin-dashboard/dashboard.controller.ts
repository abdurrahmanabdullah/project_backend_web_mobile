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
import { DashboardService } from './dashboard.service';

@Controller()
@UseGuards(JwtAuthGuard)
export class DashboardController {
  constructor(private readonly dashboardService: DashboardService) {}

  @Get('/admin/dashboard')
  async index(@GetUser('id') userId: string) {
    try {
      const {
        departmentCount,
        userCount,
        holidayCount,
        recentAttendances,
        recentUsers,
      } = await this.dashboardService.index(userId);
      return {
        departmentCount,
        userCount,
        holidayCount,
        recentAttendances,
        recentUsers,
      };
    } catch (error) {
      throw error;
    }
  }
}
