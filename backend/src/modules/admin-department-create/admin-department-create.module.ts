import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { AdminDepartmentCreateController } from './admin-department-create.controller';
import { AdminDepartmentCreateService } from './admin-department-create.service';
import { Department } from '@/entities/department.entity';

@Module({
  imports: [TypeOrmModule.forFeature([Department])],
  controllers: [AdminDepartmentCreateController],
  providers: [AdminDepartmentCreateService],
  exports: [AdminDepartmentCreateService],
})
export class AdminAdminDepartmentCreateModule {}
