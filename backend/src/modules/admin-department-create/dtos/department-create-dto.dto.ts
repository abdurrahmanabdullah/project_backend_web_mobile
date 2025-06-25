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

export class DepartmentCreateDto {
  @ApiProperty({ description: 'name' })
  @IsOptional()
  @IsString()
  name: string;
}
