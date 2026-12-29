import { PaginationDto } from '@/common/dto/pagination.dto';
import { ApiProperty } from '@nestjs/swagger';
import { IsOptional, IsString } from 'class-validator';

export class UserIndexDto extends PaginationDto {
  @ApiProperty({ description: 'Accepted, but not used yet', required: false })
  @IsOptional()
  @IsString()
  search: string;
}
