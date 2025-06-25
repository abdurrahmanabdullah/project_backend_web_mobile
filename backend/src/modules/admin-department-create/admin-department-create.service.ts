import { Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, Not } from 'typeorm';
import { Department } from '@/entities/department.entity';
import { DepartmentCreateDto } from './dtos/department-create-dto.dto';

@Injectable()
export class AdminDepartmentCreateService {
  constructor(
    @InjectRepository(Department)
    private readonly departmentRepository: Repository<Department>,
  ) {}

  async index(userId: string) {
    return {};
  }

  async create(userId: string, param: DepartmentCreateDto) {
    const department = await this.departmentRepository.save({
      name: param.name,
    });
    return department;
  }
}
