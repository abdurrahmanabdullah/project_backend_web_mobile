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
import { AdminStatusCreateService } from './admin-status-create.service';
import { StatusCreateDto } from './dtos/status-create-dto.dto';

@Controller()
@UseGuards(JwtAuthGuard)
export class AdminStatusCreateController {
  constructor(
    private readonly adminStatusCreateService: AdminStatusCreateService,
  ) {}

  @Get('/admin/statuses/create')
  async index(@GetUser('id') userId: string) {
    try {
      return {};
    } catch (error) {
      throw error;
    }
  }

  @Post('/admin/statuses/create')
  async create(@GetUser('id') userId: string, @Body() dto: StatusCreateDto) {
    try {
      const status = await this.adminStatusCreateService.create(userId, dto);
      return status;
    } catch (error) {
      throw error;
    }
  }
}
