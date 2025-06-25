// src/mail/dto/send-mail.dto.ts
import { IsArray, IsOptional, IsString } from 'class-validator';

export class SendMailDto {
  @IsString()
  userAppId: string;

  @IsString()
  to: string;

  @IsString()
  subject: string;

  @IsString()
  html: string;

  @IsOptional()
  @IsArray()
  attachments?: Array<{
    filename: string;
    content: string;
    encoding?: string;
  }>;
}
