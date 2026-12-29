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
import { ApiList, ApiProtected } from '@/common/swagger/api-docs.decorators';
import { examples } from '@/common/swagger/examples';
import { AdminNotificationService } from './admin-notification.service';
import { AdminNotificationIndexDto } from './dtos/admin-notification-index-dto.dto';

@ApiProtected('Admin / Notifications')
@Controller()
@UseGuards(JwtAuthGuard)
export class AdminNotificationController {
  constructor(
    private readonly adminNotificationService: AdminNotificationService,
  ) {}

  @Get('/admin/notifications')
  @ApiList('notifications', examples.notification.list)
  async index(
    @GetUser('id') userId: string,
    @ListParams() dto: AdminNotificationIndexDto,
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
