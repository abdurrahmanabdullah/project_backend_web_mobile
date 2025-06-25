import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { AdminDesignationCreateController } from './admin-designation-create.controller';
import { AdminDesignationCreateService } from './admin-designation-create.service';
import { Department } from '@/entities/department.entity';
import { Designation } from '@/entities/designation.entity';

@Module({
  imports: [TypeOrmModule.forFeature([Department, Designation])],
  controllers: [AdminDesignationCreateController],
  providers: [AdminDesignationCreateService],
  exports: [AdminDesignationCreateService],
})
export class AdminAdminDesignationCreateModule {}
