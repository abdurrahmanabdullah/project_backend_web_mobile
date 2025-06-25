import { Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, Not } from 'typeorm';
import { Status } from '@/entities/status.entity';
import { StatusEditDto } from './dtos/status-edit-dto.dto';

@Injectable()
export class AdminStatusEditService {
  constructor(
    @InjectRepository(Status)
    private readonly statusRepository: Repository<Status>,
  ) {}

  async index(userId: string, id: string) {
    const status = await this.statusRepository.findOne({
      select: {
        id: true,
        name: true,
      },
      where: {},
    });

    if (!status) throw new NotFoundException('Status not found');
    return status;
  }

  async edit(userId: string, id: string, param: StatusEditDto) {
    const statusExist = await this.statusRepository.findOneBy({ id });
    if (!statusExist) throw new NotFoundException('Status not found');

    const status = await this.statusRepository.update(statusExist.id, {
      name: param.name,
    });

    return status;
  }
}
