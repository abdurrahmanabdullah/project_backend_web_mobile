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
import {
  ApiEditForm,
  ApiProtected,
  ApiUpdate,
} from '@/common/swagger/api-docs.decorators';
import { examples } from '@/common/swagger/examples';
import { AdminDepartmentEditService } from './admin-department-edit.service';
import { DepartmentEditDto } from './dtos/department-edit-dto.dto';

@ApiProtected('Admin / Departments')
@Controller()
@UseGuards(JwtAuthGuard)
export class AdminDepartmentEditController {
  constructor(
    private readonly adminDepartmentEditService: AdminDepartmentEditService,
  ) {}

  @Get('/admin/departments/edit/:id')
  @ApiEditForm('department', examples.department.form)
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
  @ApiUpdate('department')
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
