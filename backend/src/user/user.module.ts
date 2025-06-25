import { User } from '@/entities/user.entity';
import { UserRegistrationService } from '@/user/services/user-registration.service';
import { UserController } from '@/user/user.controller';
import { UserService } from '@/user/user.service';
import { Module } from '@nestjs/common';
import { ConfigModule } from '@nestjs/config';
import { TypeOrmModule } from '@nestjs/typeorm';
import { UtilsModule } from '../utils/utils.module';

@Module({
  imports: [TypeOrmModule.forFeature([User]), UtilsModule, ConfigModule],
  controllers: [UserController],
  providers: [UserService, UserRegistrationService],
  exports: [UserService, UserRegistrationService],
})
export class UserModule {}
