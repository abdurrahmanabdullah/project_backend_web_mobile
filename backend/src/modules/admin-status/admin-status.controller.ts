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
import { AdminStatusService } from './admin-status.service';
import { StatusIndexDto } from './dtos/status-index-dto.dto';

@Controller()
@UseGuards(JwtAuthGuard)
export class AdminStatusController {
  constructor(private readonly adminStatusService: AdminStatusService) {}

  @Get('/admin/statuses')
  async index(@GetUser('id') userId: string, @Body() dto: StatusIndexDto) {
    try {
      const statuses = await this.adminStatusService.index(userId, dto);
      return statuses;
    } catch (error) {
      throw error;
    }
  }

  @Delete('/admin/statuses/:id')
  async delete(@GetUser('id') userId: string, @Param('id') id: string) {
    try {
      const status = await this.adminStatusService.delete(userId, id);
      return status;
    } catch (error) {
      throw error;
    }
  }
}
