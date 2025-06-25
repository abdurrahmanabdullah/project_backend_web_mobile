import { Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, Not } from 'typeorm';
import { DailyAttendance } from '@/entities/daily-attendance.entity';
import { AttendanceIndexDto } from './dtos/attendance-index-dto.dto';

@Injectable()
export class AdminAttendanceService {
  constructor(
    @InjectRepository(DailyAttendance)
    private readonly dailyAttendanceRepository: Repository<DailyAttendance>,
  ) {}

  async index(userId: string, param: AttendanceIndexDto) {
    const page = param.page || 1;
    const limit = param.limit || 10;

    const attendances = await this.dailyAttendanceRepository.find({
      select: {
        id: true,
        date: true,
        status: true,
        check_in_time: true,
        check_out_time: true,
        user_id: true,
        user: {
          id: true,
          name: true,
        },
      },
      relations: { user: true },
      where: {},
      skip: (Number(page) - 1) * Number(limit),
      take: Number(limit),
    });
    return attendances;
  }

  async delete(userId: string, id: string) {
    const entity = await this.dailyAttendanceRepository.findOneBy({ id });
    if (!entity) throw new NotFoundException('DailyAttendance not found');

    const attendance = await this.dailyAttendanceRepository.remove(entity);
    return attendance;
  }
}
