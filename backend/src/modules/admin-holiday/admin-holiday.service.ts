import { Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, Not } from 'typeorm';
import { Holiday } from '@/entities/holiday.entity';
import { HolidayIndexDto } from './dtos/holiday-index-dto.dto';

@Injectable()
export class AdminHolidayService {
  constructor(
    @InjectRepository(Holiday)
    private readonly holidayRepository: Repository<Holiday>,
  ) {}

  async index(userId: string, param: HolidayIndexDto) {
    const page = param.page || 1;
    const limit = param.limit || 10;

    const holidays = await this.holidayRepository.find({
      select: {
        id: true,
        name: true,
        date: true,
      },
      where: {},
      skip: (Number(page) - 1) * Number(limit),
      take: Number(limit),
      order: { date: 'DESC' },
    });
    return holidays;
  }

  async delete(userId: string, id: string) {
    const entity = await this.holidayRepository.findOneBy({ id });
    if (!entity) throw new NotFoundException('Holiday not found');

    const holiday = await this.holidayRepository.remove(entity);
    return holiday;
  }
}
