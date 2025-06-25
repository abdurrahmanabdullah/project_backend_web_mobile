import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { AdminDesignationEditController } from './admin-designation-edit.controller';
import { AdminDesignationEditService } from './admin-designation-edit.service';
import { Designation } from '@/entities/designation.entity';
import { Department } from '@/entities/department.entity';

@Module({
  imports: [TypeOrmModule.forFeature([Designation, Department])],
  controllers: [AdminDesignationEditController],
  providers: [AdminDesignationEditService],
  exports: [AdminDesignationEditService],
})
export class AdminAdminDesignationEditModule {}
