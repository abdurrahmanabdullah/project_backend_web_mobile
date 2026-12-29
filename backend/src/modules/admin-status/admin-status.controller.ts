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
import { AdminStatusService } from './admin-status.service';
import { StatusIndexDto } from './dtos/status-index-dto.dto';

@ApiProtected('Admin / Statuses')
@Controller()
@UseGuards(JwtAuthGuard)
export class AdminStatusController {
  constructor(private readonly adminStatusService: AdminStatusService) {}

  @Get('/admin/statuses')
  @ApiList('statuses', examples.status.list)
  async index(
    @GetUser('id') userId: string,
    @ListParams() dto: StatusIndexDto,
  ) {
    try {
      const statuses = await this.adminStatusService.index(userId, dto);
      return statuses;
    } catch (error) {
      throw error;
    }
  }

  @Delete('/admin/statuses/:id')
  @ApiRemove('status', examples.status.removed)
  async delete(@GetUser('id') userId: string, @Param('id') id: string) {
    try {
      const status = await this.adminStatusService.delete(userId, id);
      return status;
    } catch (error) {
      throw error;
    }
  }
}
