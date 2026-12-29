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
import { ApiProtected, ApiRead } from '@/common/swagger/api-docs.decorators';
import { examples } from '@/common/swagger/examples';
import { DashboardService } from './dashboard.service';

@ApiProtected('Admin / Dashboard')
@Controller()
@UseGuards(JwtAuthGuard)
export class DashboardController {
  constructor(private readonly dashboardService: DashboardService) {}

  @Get('/admin/dashboard')
  @ApiRead('Get totals and recent activity', examples.dashboard)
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
