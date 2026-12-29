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

export class StatusCreateDto {
  @ApiProperty({ description: 'Name of the status', example: 'Approved' })
  @IsOptional()
  @IsString()
  name: string;
}
