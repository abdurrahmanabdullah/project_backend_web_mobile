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
import { ListParams } from '@/common/decorators/list-params.decorator';
import {
  ApiList,
  ApiProtected,
  ApiRemove,
} from '@/common/swagger/api-docs.decorators';
import { examples } from '@/common/swagger/examples';
import { AdminDepartmentService } from './admin-department.service';
import { DepartmentIndexDto } from './dtos/department-index-dto.dto';

@ApiProtected('Admin / Departments')
@Controller()
@UseGuards(JwtAuthGuard)
export class AdminDepartmentController {
  constructor(
    private readonly adminDepartmentService: AdminDepartmentService,
  ) {}

  @Get('/admin/departments')
  @ApiList('departments', examples.department.list)
  async index(
    @GetUser('id') userId: string,
    @ListParams() dto: DepartmentIndexDto,
  ) {
    try {
      const departments = await this.adminDepartmentService.index(userId, dto);
      return departments;
    } catch (error) {
      throw error;
    }
  }

  @Delete('/admin/departments/:id')
  @ApiRemove('department', examples.department.removed)
  async delete(@GetUser('id') userId: string, @Param('id') id: string) {
    try {
      const department = await this.adminDepartmentService.delete(userId, id);
      return department;
    } catch (error) {
      throw error;
    }
  }
}
