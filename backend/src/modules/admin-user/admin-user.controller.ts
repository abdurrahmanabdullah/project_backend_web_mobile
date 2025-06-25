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
import { AdminUserService } from './admin-user.service';
import { UserIndexDto } from './dtos/user-index-dto.dto';

@Controller()
@UseGuards(JwtAuthGuard)
export class AdminUserController {
  constructor(private readonly adminUserService: AdminUserService) {}

  @Get('/admin/users')
  async index(@GetUser('id') userId: string, @Body() dto: UserIndexDto) {
    try {
      const users = await this.adminUserService.index(userId, dto);
      return users;
    } catch (error) {
      throw error;
    }
  }
}
