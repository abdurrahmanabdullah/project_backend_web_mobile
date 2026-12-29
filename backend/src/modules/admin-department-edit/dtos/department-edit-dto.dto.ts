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

export class DepartmentEditDto {
  @ApiProperty({
    description: 'Name of the department',
    example: 'Engineering',
  })
  @IsOptional()
  @IsString()
  name: string;
}
