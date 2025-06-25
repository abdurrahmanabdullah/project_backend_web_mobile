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

export class WorkScheduleCreateDto {
  @ApiProperty({ description: 'name' })
  @IsOptional()
  @IsString()
  name: string;

  @ApiProperty({ description: 'start_time' })
  @IsOptional()
  @IsString()
  start_time: string;

  @ApiProperty({ description: 'end_time' })
  @IsOptional()
  @IsString()
  end_time: string;

  @ApiProperty({ description: 'break_duration_minutes' })
  @IsOptional()
  @IsString()
  break_duration_minutes: string;
}
