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
import { AdminNotificationService } from './admin-notification.service';
import { AdminNotificationIndexDto } from './dtos/admin-notification-index-dto.dto';

@Controller()
@UseGuards(JwtAuthGuard)
export class AdminNotificationController {
  constructor(
    private readonly adminNotificationService: AdminNotificationService,
  ) {}

  @Get('/admin/notifications')
  async index(
    @GetUser('id') userId: string,
    @Body() dto: AdminNotificationIndexDto,
  ) {
    try {
      const notifications = await this.adminNotificationService.index(
        userId,
        dto,
      );
      return notifications;
    } catch (error) {
      throw error;
    }
  }
}
