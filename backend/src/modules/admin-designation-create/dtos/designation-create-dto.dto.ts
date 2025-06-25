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

export class DesignationCreateDto {
  @ApiProperty({ description: 'name' })
  @IsOptional()
  @IsString()
  name: string;

  @ApiProperty({ description: 'department_id' })
  @IsOptional()
  @IsString()
  department_id: string;
}
