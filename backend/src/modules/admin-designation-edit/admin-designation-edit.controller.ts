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
import { AdminDesignationEditService } from './admin-designation-edit.service';
import { DesignationEditDto } from './dtos/designation-edit-dto.dto';

@ApiProtected('Admin / Designations')
@Controller()
@UseGuards(JwtAuthGuard)
export class AdminDesignationEditController {
  constructor(
    private readonly adminDesignationEditService: AdminDesignationEditService,
  ) {}

  @Get('/admin/designations/edit/:id')
  @ApiEditForm('designation', examples.designation.form)
  async index(@GetUser('id') userId: string, @Param('id') id: string) {
    try {
      const { designation, departments } =
        await this.adminDesignationEditService.index(userId, id);
      return { departments, designation };
    } catch (error) {
      throw error;
    }
  }

  @Put('/admin/designations/edit/:id')
  @ApiUpdate('designation')
  async edit(
    @GetUser('id') userId: string,
    @Param('id') id: string,
    @Body() dto: DesignationEditDto,
  ) {
    try {
      const designation = await this.adminDesignationEditService.edit(
        userId,
        id,
        dto,
      );
      return designation;
    } catch (error) {
      throw error;
    }
  }
}
