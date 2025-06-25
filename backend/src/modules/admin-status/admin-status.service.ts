import { Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, Not } from 'typeorm';
import { Status } from '@/entities/status.entity';
import { StatusIndexDto } from './dtos/status-index-dto.dto';

@Injectable()
export class AdminStatusService {
  constructor(
    @InjectRepository(Status)
    private readonly statusRepository: Repository<Status>,
  ) {}

  async index(userId: string, param: StatusIndexDto) {
    const page = param.page || 1;
    const limit = param.limit || 10;

    const statuses = await this.statusRepository.find({
      select: {
        id: true,
        name: true,
        created_at: true,
      },
      where: {},
      skip: (Number(page) - 1) * Number(limit),
      take: Number(limit),
    });
    return statuses;
  }

  async delete(userId: string, id: string) {
    const entity = await this.statusRepository.findOneBy({ id });
    if (!entity) throw new NotFoundException('Status not found');

    const status = await this.statusRepository.remove(entity);
    return status;
  }
}
