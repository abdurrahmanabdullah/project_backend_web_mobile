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
import { AdminDepartmentService } from './admin-department.service';
import { DepartmentIndexDto } from './dtos/department-index-dto.dto';

@Controller()
@UseGuards(JwtAuthGuard)
export class AdminDepartmentController {
  constructor(
    private readonly adminDepartmentService: AdminDepartmentService,
  ) {}

  @Get('/admin/departments')
  async index(@GetUser('id') userId: string, @Body() dto: DepartmentIndexDto) {
    try {
      const departments = await this.adminDepartmentService.index(userId, dto);
      return departments;
    } catch (error) {
      throw error;
    }
  }

  @Delete('/admin/departments/:id')
  async delete(@GetUser('id') userId: string, @Param('id') id: string) {
    try {
      const department = await this.adminDepartmentService.delete(userId, id);
      return department;
    } catch (error) {
      throw error;
    }
  }
}
