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
import { AdminStatusCreateService } from './admin-status-create.service';
import { StatusCreateDto } from './dtos/status-create-dto.dto';

@ApiProtected('Admin / Statuses')
@Controller()
@UseGuards(JwtAuthGuard)
export class AdminStatusCreateController {
  constructor(
    private readonly adminStatusCreateService: AdminStatusCreateService,
  ) {}

  @Get('/admin/statuses/create')
  @ApiRead('Get data for the create status form', {}, 'Always empty.')
  async index(@GetUser('id') userId: string) {
    try {
      return {};
    } catch (error) {
      throw error;
    }
  }

  @Post('/admin/statuses/create')
  @ApiCreate('status', examples.status.created)
  async create(@GetUser('id') userId: string, @Body() dto: StatusCreateDto) {
    try {
      const status = await this.adminStatusCreateService.create(userId, dto);
      return status;
    } catch (error) {
      throw error;
    }
  }
}
