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
  @ApiProperty({
    description: 'Name of the designation',
    example: 'Software Engineer',
  })
  @IsOptional()
  @IsString()
  name: string;

  @ApiProperty({
    description: 'ID of the department',
    example: '3f2b8c1e-5d4a-4b6f-9a7e-1c2d3e4f5a6b',
  })
  @IsOptional()
  @IsString()
  department_id: string;
}
