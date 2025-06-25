import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { AdminDepartmentEditController } from './admin-department-edit.controller';
import { AdminDepartmentEditService } from './admin-department-edit.service';
import { Department } from '@/entities/department.entity';

@Module({
  imports: [TypeOrmModule.forFeature([Department])],
  controllers: [AdminDepartmentEditController],
  providers: [AdminDepartmentEditService],
  exports: [AdminDepartmentEditService],
})
export class AdminAdminDepartmentEditModule {}
