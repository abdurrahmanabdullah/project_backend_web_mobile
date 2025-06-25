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
  @ApiProperty({ description: 'site_name' })
  @IsOptional()
  @IsString()
  site_name: string;

  @ApiProperty({ description: 'site_description' })
  @IsOptional()
  @IsString()
  site_description: string;

  @ApiProperty({ description: 'site_logo' })
  @IsOptional()
  @IsString()
  site_logo: string;

  @ApiProperty({ description: 'site_favicon' })
  @IsOptional()
  @IsString()
  site_favicon: string;

  @ApiProperty({ description: 'contact_email' })
  @IsOptional()
  @IsString()
  contact_email: string;

  @ApiProperty({ description: 'contact_phone' })
  @IsOptional()
  @IsString()
  contact_phone: string;
}
