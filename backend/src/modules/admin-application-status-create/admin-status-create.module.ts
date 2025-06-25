import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { AdminStatusCreateController } from './admin-status-create.controller';
import { AdminStatusCreateService } from './admin-status-create.service';
import { Status } from '@/entities/status.entity';

@Module({
  imports: [TypeOrmModule.forFeature([Status])],
  controllers: [AdminStatusCreateController],
  providers: [AdminStatusCreateService],
  exports: [AdminStatusCreateService],
})
export class AdminAdminStatusCreateModule {}
