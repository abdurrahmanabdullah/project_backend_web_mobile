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
import { ApiList, ApiProtected } from '@/common/swagger/api-docs.decorators';
import { examples } from '@/common/swagger/examples';
import { AdminUserService } from './admin-user.service';
import { UserIndexDto } from './dtos/user-index-dto.dto';

@ApiProtected('Admin / Users')
@Controller()
@UseGuards(JwtAuthGuard)
export class AdminUserController {
  constructor(private readonly adminUserService: AdminUserService) {}

  @Get('/admin/users')
  @ApiList('users', examples.user.list)
  async index(@GetUser('id') userId: string, @ListParams() dto: UserIndexDto) {
    try {
      const users = await this.adminUserService.index(userId, dto);
      return users;
    } catch (error) {
      throw error;
    }
  }
}
