import { Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, Not } from 'typeorm';
import { Status } from '@/entities/status.entity';
import { StatusCreateDto } from './dtos/status-create-dto.dto';

@Injectable()
export class AdminStatusCreateService {
  constructor(
    @InjectRepository(Status)
    private readonly statusRepository: Repository<Status>,
  ) {}

  async index(userId: string) {
    return {};
  }

  async create(userId: string, param: StatusCreateDto) {
    const status = await this.statusRepository.save({
      name: param.name,
    });
    return status;
  }
}
