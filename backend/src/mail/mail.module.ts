// src/mail/mail.module.ts

import { User } from '@/entities/user.entity';
import { Module } from '@nestjs/common';
import { ConfigModule } from '@nestjs/config';
import { TypeOrmModule } from '@nestjs/typeorm';
import { MailService } from './mail.service';

@Module({
  imports: [ConfigModule, TypeOrmModule.forFeature([User])],
  providers: [MailService],
  exports: [MailService],
})
export class MailModule {}
