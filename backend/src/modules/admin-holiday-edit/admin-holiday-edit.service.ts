import { Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, Not } from 'typeorm';
import { Holiday } from '@/entities/holiday.entity';
import { HolidayEditDto } from './dtos/holiday-edit-dto.dto';

@Injectable()
export class AdminHolidayEditService {
  constructor(
    @InjectRepository(Holiday)
    private readonly holidayRepository: Repository<Holiday>,
  ) {}

  async index(userId: string, id: string) {
    const holiday = await this.holidayRepository.findOne({
      select: {
        id: true,
        name: true,
        date: true,
      },
      where: {},
    });

    if (!holiday) throw new NotFoundException('Holiday not found');
    return holiday;
  }

  async edit(userId: string, id: string, param: HolidayEditDto) {
    const holidayExist = await this.holidayRepository.findOneBy({ id });
    if (!holidayExist) throw new NotFoundException('Holiday not found');

    const holiday = await this.holidayRepository.update(holidayExist.id, {
      name: param.name,
      date: param.date,
    });

    return holiday;
  }
}
