import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { AdminDepartmentController } from './admin-department.controller';
import { AdminDepartmentService } from './admin-department.service';
import { Department } from '@/entities/department.entity';

@Module({
  imports: [TypeOrmModule.forFeature([Department])],
  controllers: [AdminDepartmentController],
  providers: [AdminDepartmentService],
  exports: [AdminDepartmentService],
})
export class AdminAdminDepartmentModule {}
