import { Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, Not } from 'typeorm';
import { Department } from '@/entities/department.entity';
import { DepartmentIndexDto } from './dtos/department-index-dto.dto';

@Injectable()
export class AdminDepartmentService {
  constructor(
    @InjectRepository(Department)
    private readonly departmentRepository: Repository<Department>,
  ) {}

  async index(userId: string, param: DepartmentIndexDto) {
    const page = param.page || 1;
    const limit = param.limit || 10;

    const departments = await this.departmentRepository.find({
      select: {
        id: true,
        name: true,
        created_at: true,
      },
      where: {},
      skip: (Number(page) - 1) * Number(limit),
      take: Number(limit),
    });
    return departments;
  }

  async delete(userId: string, id: string) {
    const entity = await this.departmentRepository.findOneBy({ id });
    if (!entity) throw new NotFoundException('Department not found');

    const department = await this.departmentRepository.remove(entity);
    return department;
  }
}
