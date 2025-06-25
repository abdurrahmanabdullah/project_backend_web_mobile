import { Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, Not } from 'typeorm';
import { WorkSchedule } from '@/entities/work-schedule.entity';
import { WorkScheduleEditDto } from './dtos/work-schedule-edit-dto.dto';

@Injectable()
export class AdminWorkScheduleEditService {
  constructor(
    @InjectRepository(WorkSchedule)
    private readonly workScheduleRepository: Repository<WorkSchedule>,
  ) {}

  async index(userId: string, id: string) {
    const workSchedule = await this.workScheduleRepository.findOne({
      select: {
        id: true,
        name: true,
        start_time: true,
        end_time: true,
        break_duration_minutes: true,
      },
      where: {},
    });

    if (!workSchedule) throw new NotFoundException('WorkSchedule not found');
    return workSchedule;
  }

  async edit(userId: string, id: string, param: WorkScheduleEditDto) {
    const workScheduleExist = await this.workScheduleRepository.findOneBy({
      id,
    });
    if (!workScheduleExist)
      throw new NotFoundException('WorkSchedule not found');

    const workSchedule = await this.workScheduleRepository.update(
      workScheduleExist.id,
      {
        name: param.name,
        start_time: param.start_time,
        end_time: param.end_time,
        break_duration_minutes: param.break_duration_minutes,
      },
    );

    return workSchedule;
  }
}
