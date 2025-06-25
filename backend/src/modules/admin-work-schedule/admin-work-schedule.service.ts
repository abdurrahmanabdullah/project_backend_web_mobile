import { Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, Not } from 'typeorm';
import { WorkSchedule } from '@/entities/work-schedule.entity';
import { WorkScheduleIndexDto } from './dtos/work-schedule-index-dto.dto';

@Injectable()
export class AdminWorkScheduleService {
  constructor(
    @InjectRepository(WorkSchedule)
    private readonly workScheduleRepository: Repository<WorkSchedule>,
  ) {}

  async index(userId: string, param: WorkScheduleIndexDto) {
    const page = param.page || 1;
    const limit = param.limit || 10;

    const workSchedules = await this.workScheduleRepository.find({
      select: {
        id: true,
        name: true,
        start_time: true,
        end_time: true,
        break_duration_minutes: true,
      },
      where: {},
      skip: (Number(page) - 1) * Number(limit),
      take: Number(limit),
    });
    return workSchedules;
  }

  async delete(userId: string, id: string) {
    const entity = await this.workScheduleRepository.findOneBy({ id });
    if (!entity) throw new NotFoundException('WorkSchedule not found');

    const workSchedule = await this.workScheduleRepository.remove(entity);
    return workSchedule;
  }
}
