import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { AdminDesignationController } from './admin-designation.controller';
import { AdminDesignationService } from './admin-designation.service';
import { Designation } from '@/entities/designation.entity';

@Module({
  imports: [TypeOrmModule.forFeature([Designation])],
  controllers: [AdminDesignationController],
  providers: [AdminDesignationService],
  exports: [AdminDesignationService],
})
export class AdminAdminDesignationModule {}
