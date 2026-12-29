import {
  IsNotEmpty,
  IsOptional,
  IsString,
  IsNumber,
  IsBoolean,
  IsDate,
  IsEmail,
} from 'class-validator';
import { ApiProperty } from '@nestjs/swagger';

export class SettingsDto {
  @ApiProperty({
    description: 'Name of the site',
    example: 'Time & Attendance',
  })
  @IsOptional()
  @IsString()
  site_name: string;

  @ApiProperty({
    description: 'Short description',
    example: 'Attendance tracking',
    required: false,
  })
  @IsOptional()
  @IsString()
  site_description: string;

  @ApiProperty({
    description: 'Link to the logo',
    example: 'https://example.com/logo.png',
    required: false,
  })
  @IsOptional()
  @IsString()
  site_logo: string;

  @ApiProperty({
    description: 'Link to the browser tab icon',
    example: 'https://example.com/favicon.ico',
    required: false,
  })
  @IsOptional()
  @IsString()
  site_favicon: string;

  @ApiProperty({
    description: 'Contact email',
    example: 'contact@example.com',
    required: false,
  })
  @IsOptional()
  @IsString()
  contact_email: string;

  @ApiProperty({
    description: 'Contact phone',
    example: '+8801700000000',
    required: false,
  })
  @IsOptional()
  @IsString()
  contact_phone: string;
}
