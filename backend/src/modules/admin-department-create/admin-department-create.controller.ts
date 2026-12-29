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
  ApiCreate,
  ApiProtected,
  ApiRead,
} from '@/common/swagger/api-docs.decorators';
import { examples } from '@/common/swagger/examples';
import { AdminDepartmentCreateService } from './admin-department-create.service';
import { DepartmentCreateDto } from './dtos/department-create-dto.dto';

@ApiProtected('Admin / Departments')
@Controller()
@UseGuards(JwtAuthGuard)
export class AdminDepartmentCreateController {
  constructor(
    private readonly adminDepartmentCreateService: AdminDepartmentCreateService,
  ) {}

  @Get('/admin/departments/create')
  @ApiRead('Get data for the create department form', {}, 'Always empty.')
  async index(@GetUser('id') userId: string) {
    try {
      return {};
    } catch (error) {
      throw error;
    }
  }

  @Post('/admin/departments/create')
  @ApiCreate('department', examples.department.created)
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
