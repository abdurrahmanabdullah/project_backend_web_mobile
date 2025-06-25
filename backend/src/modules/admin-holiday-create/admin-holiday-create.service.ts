import { Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, Not } from 'typeorm';
import { Holiday } from '@/entities/holiday.entity';
import { HolidayCreateDto } from './dtos/holiday-create-dto.dto';

@Injectable()
export class AdminHolidayCreateService {
  constructor(
    @InjectRepository(Holiday)
    private readonly holidayRepository: Repository<Holiday>,
  ) {}

  async index(userId: string) {
    return {};
  }

  async create(userId: string, param: HolidayCreateDto) {
    const holiday = await this.holidayRepository.save({
      name: param.name,
      date: param.date,
    });
    return holiday;
  }
}
