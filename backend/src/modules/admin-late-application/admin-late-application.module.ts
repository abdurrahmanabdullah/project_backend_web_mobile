import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { AdminLateApplicationController } from './admin-late-application.controller';
import { AdminLateApplicationService } from './admin-late-application.service';
import { LateApplication } from '@/entities/late-application.entity';

@Module({
  imports: [TypeOrmModule.forFeature([LateApplication])],
  controllers: [AdminLateApplicationController],
  providers: [AdminLateApplicationService],
  exports: [AdminLateApplicationService],
})
export class AdminAdminLateApplicationModule {}
