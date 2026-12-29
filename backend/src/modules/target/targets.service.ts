
import { Injectable } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';

import { Target } from '@/entities/target.entity';
import { CreateTargetDto } from './dtos/create-target.dto';

@Injectable()
export class TargetsService {
  constructor(
    @InjectRepository(Target)
    private readonly targetRepository: Repository<Target>,
  ) {}

  async create(dto: CreateTargetDto) {
    const target = this.targetRepository.create(dto);

    return this.targetRepository.save(target);
  }

  async findAll() {
    return this.targetRepository.find({
      order: { id: 'DESC' },
    });
  }
}
