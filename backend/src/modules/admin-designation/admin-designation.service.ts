import { Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, Not } from 'typeorm';
import { Designation } from '@/entities/designation.entity';
import { DesignationIndexDto } from './dtos/designation-index-dto.dto';

@Injectable()
export class AdminDesignationService {
  constructor(
    @InjectRepository(Designation)
    private readonly designationRepository: Repository<Designation>,
  ) {}

  async index(userId: string, param: DesignationIndexDto) {
    const page = param.page || 1;
    const limit = param.limit || 10;

    const designations = await this.designationRepository.find({
      select: {
        id: true,
        name: true,
        department_id: true,
        created_at: true,
        department: {
          id: true,
          name: true,
        },
      },
      relations: { department: true },
      where: {},
      skip: (Number(page) - 1) * Number(limit),
      take: Number(limit),
    });
    return designations;
  }

  async delete(userId: string, id: string) {
    const entity = await this.designationRepository.findOneBy({ id });
    if (!entity) throw new NotFoundException('Designation not found');

    const designation = await this.designationRepository.remove(entity);
    return designation;
  }
}
