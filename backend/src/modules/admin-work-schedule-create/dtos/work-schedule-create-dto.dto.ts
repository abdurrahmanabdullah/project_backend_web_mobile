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
  @ApiProperty({
    description: 'Name of the work schedule',
    example: 'Morning shift',
  })
  @IsOptional()
  @IsString()
  name: string;

  @ApiProperty({ description: 'Start of the working day', example: '09:00' })
  @IsOptional()
  @IsString()
  start_time: string;

  @ApiProperty({ description: 'End of the working day', example: '18:00' })
  @IsOptional()
  @IsString()
  end_time: string;

  @ApiProperty({
    description: 'Break length in minutes, sent as text',
    example: '60',
  })
  @IsOptional()
  @IsString()
  break_duration_minutes: string;
}
