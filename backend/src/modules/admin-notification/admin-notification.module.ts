import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { AdminNotificationController } from './admin-notification.controller';
import { AdminNotificationService } from './admin-notification.service';
import { AppNotification } from '@/entities/app-notification.entity';

@Module({
  imports: [TypeOrmModule.forFeature([AppNotification])],
  controllers: [AdminNotificationController],
  providers: [AdminNotificationService],
  exports: [AdminNotificationService],
})
export class AdminAdminNotificationModule {}
