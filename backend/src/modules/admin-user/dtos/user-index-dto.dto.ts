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

export class UserIndexDto {
  @ApiProperty({ description: 'page' })
  @IsOptional()
  @IsNumber()
  page: number;

  @ApiProperty({ description: 'limit' })
  @IsOptional()
  @IsNumber()
  limit: number;

  @ApiProperty({ description: 'search' })
  @IsOptional()
  @IsString()
  search: string;
}
