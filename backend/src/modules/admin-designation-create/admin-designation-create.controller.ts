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
import { AdminDesignationCreateService } from './admin-designation-create.service';
import { DesignationCreateDto } from './dtos/designation-create-dto.dto';

@ApiProtected('Admin / Designations')
@Controller()
@UseGuards(JwtAuthGuard)
export class AdminDesignationCreateController {
  constructor(
    private readonly adminDesignationCreateService: AdminDesignationCreateService,
  ) {}

  @Get('/admin/designations/create')
  @ApiRead(
    'Get departments for the create designation form',
    examples.designation.departments,
  )
  async index(@GetUser('id') userId: string) {
    try {
      const departments =
        await this.adminDesignationCreateService.index(userId);
      return departments;
    } catch (error) {
      throw error;
    }
  }

  @Post('/admin/designations')
  @ApiCreate('designation', examples.designation.created)
  async create(
    @GetUser('id') userId: string,
    @Body() dto: DesignationCreateDto,
  ) {
    try {
      const designation = await this.adminDesignationCreateService.create(
        userId,
        dto,
      );
      return designation;
    } catch (error) {
      throw error;
    }
  }
}
