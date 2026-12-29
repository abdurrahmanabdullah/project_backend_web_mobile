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
import { AdminStatusEditService } from './admin-status-edit.service';
import { StatusEditDto } from './dtos/status-edit-dto.dto';

@ApiProtected('Admin / Statuses')
@Controller()
@UseGuards(JwtAuthGuard)
export class AdminStatusEditController {
  constructor(
    private readonly adminStatusEditService: AdminStatusEditService,
  ) {}

  @Get('/admin/statuses/edit/:id')
  @ApiEditForm('status', examples.status.form)
  async index(@GetUser('id') userId: string, @Param('id') id: string) {
    try {
      const status = await this.adminStatusEditService.index(userId, id);
      return status;
    } catch (error) {
      throw error;
    }
  }

  @Put('/admin/statuses/edit/:id')
  @ApiUpdate('status')
  async edit(
    @GetUser('id') userId: string,
    @Param('id') id: string,
    @Body() dto: StatusEditDto,
  ) {
    try {
      const status = await this.adminStatusEditService.edit(userId, id, dto);
      return status;
    } catch (error) {
      throw error;
    }
  }
}
