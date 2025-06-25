import { Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, Not } from 'typeorm';
import { Department } from '@/entities/department.entity';
import { DepartmentEditDto } from './dtos/department-edit-dto.dto';

@Injectable()
export class AdminDepartmentEditService {
  constructor(
    @InjectRepository(Department)
    private readonly departmentRepository: Repository<Department>,
  ) {}

  async index(userId: string, id: string) {
    const department = await this.departmentRepository.findOne({
      select: {
        id: true,
        name: true,
      },
      where: {},
    });

    if (!department) throw new NotFoundException('Department not found');
    return department;
  }

  async edit(userId: string, id: string, param: DepartmentEditDto) {
    const departmentExist = await this.departmentRepository.findOneBy({ id });
    if (!departmentExist) throw new NotFoundException('Department not found');

    const department = await this.departmentRepository.update(
      departmentExist.id,
      {
        name: param.name,
      },
    );

    return department;
  }
}
