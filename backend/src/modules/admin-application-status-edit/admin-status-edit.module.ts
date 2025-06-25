import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { AdminStatusEditController } from './admin-status-edit.controller';
import { AdminStatusEditService } from './admin-status-edit.service';
import { Status } from '@/entities/status.entity';

@Module({
  imports: [TypeOrmModule.forFeature([Status])],
  controllers: [AdminStatusEditController],
  providers: [AdminStatusEditService],
  exports: [AdminStatusEditService],
})
export class AdminAdminStatusEditModule {}
