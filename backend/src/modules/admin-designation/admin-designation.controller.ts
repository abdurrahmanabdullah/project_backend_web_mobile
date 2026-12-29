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
import { AdminDesignationService } from './admin-designation.service';
import { DesignationIndexDto } from './dtos/designation-index-dto.dto';

@ApiProtected('Admin / Designations')
@Controller()
@UseGuards(JwtAuthGuard)
export class AdminDesignationController {
  constructor(
    private readonly adminDesignationService: AdminDesignationService,
  ) {}

  @Get('/admin/designations')
  @ApiList('designations', examples.designation.list)
  async index(
    @GetUser('id') userId: string,
    @ListParams() dto: DesignationIndexDto,
  ) {
    try {
      const designations = await this.adminDesignationService.index(
        userId,
        dto,
      );
      return designations;
    } catch (error) {
      throw error;
    }
  }

  @Delete('/admin/designations/:id')
  @ApiRemove('designation', examples.designation.removed)
  async delete(@GetUser('id') userId: string, @Param('id') id: string) {
    try {
      const designation = await this.adminDesignationService.delete(userId, id);
      return designation;
    } catch (error) {
      throw error;
    }
  }
}
