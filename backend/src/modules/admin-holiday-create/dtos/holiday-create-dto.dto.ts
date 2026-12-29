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

export class HolidayCreateDto {
  @ApiProperty({ description: 'Name of the holiday', example: 'New Year' })
  @IsOptional()
  @IsString()
  name: string;

  @ApiProperty({ description: 'Date of the holiday', example: '2026-01-01' })
  @IsOptional()
  @IsString()
  date: string;
}
