import { Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, Not } from 'typeorm';
import { Designation } from '@/entities/designation.entity';
import { Department } from '@/entities/department.entity';
import { DesignationEditDto } from './dtos/designation-edit-dto.dto';

@Injectable()
export class AdminDesignationEditService {
  constructor(
    @InjectRepository(Designation)
    private readonly designationRepository: Repository<Designation>,
    @InjectRepository(Department)
    private readonly departmentRepository: Repository<Department>,
  ) {}

  async index(userId: string, id: string) {
    const designation = await this.designationRepository.findOne({
      select: {
        id: true,
        name: true,
        department_id: true,
      },
      where: {},
    });

    if (!designation) throw new NotFoundException('Designation not found');
    const departments = await this.departmentRepository.find({
      select: {
        id: true,
        name: true,
      },
      where: {},
    });
    return {
      designation,
      departments,
    };
  }

  async edit(userId: string, id: string, param: DesignationEditDto) {
    const designationExist = await this.designationRepository.findOneBy({ id });
    if (!designationExist) throw new NotFoundException('Designation not found');

    const designation = await this.designationRepository.update(
      designationExist.id,
      {
        name: param.name,
        department_id: param.department_id,
      },
    );

    return designation;
  }
}
