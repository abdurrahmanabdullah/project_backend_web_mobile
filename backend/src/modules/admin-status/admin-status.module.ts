import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { AdminStatusController } from './admin-status.controller';
import { AdminStatusService } from './admin-status.service';
import { Status } from '@/entities/status.entity';

@Module({
  imports: [TypeOrmModule.forFeature([Status])],
  controllers: [AdminStatusController],
  providers: [AdminStatusService],
  exports: [AdminStatusService],
})
export class AdminAdminStatusModule {}
