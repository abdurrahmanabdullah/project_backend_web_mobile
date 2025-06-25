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
  @ApiProperty({ description: 'name' })
  @IsOptional()
  @IsString()
  name: string;

  @ApiProperty({ description: 'date' })
  @IsOptional()
  @IsString()
  date: string;
}
