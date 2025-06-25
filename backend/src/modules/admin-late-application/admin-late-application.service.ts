import { Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, Not } from 'typeorm';
import { LateApplication } from '@/entities/late-application.entity';
import { LateApplicationIndexDto } from './dtos/late-application-index-dto.dto';

@Injectable()
export class AdminLateApplicationService {
  constructor(
    @InjectRepository(LateApplication)
    private readonly lateApplicationRepository: Repository<LateApplication>,
  ) {}

  async index(userId: string, param: LateApplicationIndexDto) {
    const page = param.page || 1;
    const limit = param.limit || 10;

    const lateApplications = await this.lateApplicationRepository.find({
      select: {
        id: true,
        user_id: true,
        date: true,
        reason: true,
        status_id: true,
        created_at: true,
        updated_at: true,
        user: {
          id: true,
          name: true,
          email: true,
        },
        status: {
          id: true,
          name: true,
        },
      },
      relations: { user: true, status: true },
      where: {},
      skip: (Number(page) - 1) * Number(limit),
      take: Number(limit),
      order: { created_at: 'DESC' },
    });
    return lateApplications;
  }
}
