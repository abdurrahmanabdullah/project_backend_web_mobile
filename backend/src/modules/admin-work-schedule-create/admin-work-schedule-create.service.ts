import { Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, Not } from 'typeorm';
import { WorkSchedule } from '@/entities/work-schedule.entity';
import { WorkScheduleCreateDto } from './dtos/work-schedule-create-dto.dto';

@Injectable()
export class AdminWorkScheduleCreateService {
  constructor(
    @InjectRepository(WorkSchedule)
    private readonly workScheduleRepository: Repository<WorkSchedule>,
  ) {}

  async index(userId: string) {
    return {};
  }

  async create(userId: string, param: WorkScheduleCreateDto) {
    const workSchedule = await this.workScheduleRepository.save({
      name: param.name,
      start_time: param.start_time,
      end_time: param.end_time,
      break_duration_minutes: param.break_duration_minutes,
    });
    return workSchedule;
  }
}
