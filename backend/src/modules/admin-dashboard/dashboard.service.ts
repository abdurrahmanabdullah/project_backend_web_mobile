import { Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, Not } from 'typeorm';
import { Department } from '@/entities/department.entity';
import { User } from '@/entities/user.entity';
import { Holiday } from '@/entities/holiday.entity';
import { DailyAttendance } from '@/entities/daily-attendance.entity';

@Injectable()
export class DashboardService {
  constructor(
    @InjectRepository(Department)
    private readonly departmentRepository: Repository<Department>,
    @InjectRepository(User)
    private readonly userRepository: Repository<User>,
    @InjectRepository(Holiday)
    private readonly holidayRepository: Repository<Holiday>,
    @InjectRepository(DailyAttendance)
    private readonly dailyAttendanceRepository: Repository<DailyAttendance>,
  ) {}

  async index(userId: string) {
    const departmentCount = await this.departmentRepository.count({
      where: {},
    });
    const userCount = await this.userRepository.count({
      where: {},
    });
    const holidayCount = await this.holidayRepository.count({
      where: {},
    });
    const recentAttendances = await this.dailyAttendanceRepository.find({
      select: {
        id: true,
        date: true,
        status: true,
        check_in_time: true,
        check_out_time: true,
        user: {
          id: true,
          name: true,
          image: true,
        },
      },
      relations: { user: true },
      where: {},
    });
    const recentUsers = await this.userRepository.find({
      select: {
        id: true,
        name: true,
        email: true,
        username: true,
        role: true,
        is_active: true,
        created_at: true,
      },
      where: {},
    });
    return {
      departmentCount,
      userCount,
      holidayCount,
      recentAttendances,
      recentUsers,
    };
  }
}
