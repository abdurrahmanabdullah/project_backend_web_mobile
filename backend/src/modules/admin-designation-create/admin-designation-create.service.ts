import { Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, Not } from 'typeorm';
import { Department } from '@/entities/department.entity';
import { Designation } from '@/entities/designation.entity';
import { DesignationCreateDto } from './dtos/designation-create-dto.dto';

@Injectable()
export class AdminDesignationCreateService {
  constructor(
    @InjectRepository(Department)
    private readonly departmentRepository: Repository<Department>,
    @InjectRepository(Designation)
    private readonly designationRepository: Repository<Designation>,
  ) {}

  async index(userId: string) {
    const departments = await this.departmentRepository.find({
      select: {
        id: true,
        name: true,
      },
      where: {},
    });
    return departments;
  }

  async create(userId: string, param: DesignationCreateDto) {
    const designation = await this.designationRepository.save({
      name: param.name,
      department_id: param.department_id,
    });
    return designation;
  }
}
