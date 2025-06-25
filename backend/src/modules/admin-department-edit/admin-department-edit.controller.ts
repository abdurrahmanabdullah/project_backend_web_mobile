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
import { AdminDepartmentEditService } from './admin-department-edit.service';
import { DepartmentEditDto } from './dtos/department-edit-dto.dto';

@Controller()
@UseGuards(JwtAuthGuard)
export class AdminDepartmentEditController {
  constructor(
    private readonly adminDepartmentEditService: AdminDepartmentEditService,
  ) {}

  @Get('/admin/departments/edit/:id')
  async index(@GetUser('id') userId: string, @Param('id') id: string) {
    try {
      const department = await this.adminDepartmentEditService.index(
        userId,
        id,
      );
      return department;
    } catch (error) {
      throw error;
    }
  }

  @Put('/admin/departments/edit/:id')
  async edit(
    @GetUser('id') userId: string,
    @Param('id') id: string,
    @Body() dto: DepartmentEditDto,
  ) {
    try {
      const department = await this.adminDepartmentEditService.edit(
        userId,
        id,
        dto,
      );
      return department;
    } catch (error) {
      throw error;
    }
  }
}
