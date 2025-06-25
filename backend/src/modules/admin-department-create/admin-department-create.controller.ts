import {
  Controller,
  Get,
  Post,
  Put,
  Delete,
  Body,
  Param,
  Query,
  UseGuards,
} from '@nestjs/common';
import { JwtAuthGuard } from '@/auth/guards/jwt-auth.guard';
import { GetUser } from '@/auth/decorators/get-user.decorator';
import { AdminDepartmentCreateService } from './admin-department-create.service';
import { DepartmentCreateDto } from './dtos/department-create-dto.dto';

@Controller()
@UseGuards(JwtAuthGuard)
export class AdminDepartmentCreateController {
  constructor(
    private readonly adminDepartmentCreateService: AdminDepartmentCreateService,
  ) {}

  @Get('/admin/departments/create')
  async index(@GetUser('id') userId: string) {
    try {
      return {};
    } catch (error) {
      throw error;
    }
  }

  @Post('/admin/departments/create')
  async create(
    @GetUser('id') userId: string,
    @Body() dto: DepartmentCreateDto,
  ) {
    try {
      const department = await this.adminDepartmentCreateService.create(
        userId,
        dto,
      );
      return department;
    } catch (error) {
      throw error;
    }
  }
}
