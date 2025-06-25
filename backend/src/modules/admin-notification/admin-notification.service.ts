import { Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, Not } from 'typeorm';
import { AppNotification } from '@/entities/app-notification.entity';
import { AdminNotificationIndexDto } from './dtos/admin-notification-index-dto.dto';

@Injectable()
export class AdminNotificationService {
  constructor(
    @InjectRepository(AppNotification)
    private readonly appNotificationRepository: Repository<AppNotification>,
  ) {}

  async index(userId: string, param: AdminNotificationIndexDto) {
    const page = param.page || 1;
    const limit = param.limit || 10;

    const notifications = await this.appNotificationRepository.find({
      select: {
        id: true,
        user_id: true,
        late_application_id: true,
        title: true,
        message: true,
        type: true,
        is_read: true,
        created_at: true,
        user: {
          id: true,
          name: true,
          email: true,
        },
        lateApplication: {
          id: true,
          date: true,
          reason: true,
        },
      },
      relations: { user: true, lateApplication: true },
      where: {},
      skip: (Number(page) - 1) * Number(limit),
      take: Number(limit),
      order: { created_at: 'DESC' },
    });
    return notifications;
  }
}
