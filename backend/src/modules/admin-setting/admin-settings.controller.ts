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
import { AdminSettingsService } from './admin-settings.service';
import { SettingsDto } from './dtos/settings-dto.dto';

@Controller()
@UseGuards(JwtAuthGuard)
export class AdminSettingsController {
  constructor(private readonly adminSettingsService: AdminSettingsService) {}

  @Get('/admin/settings')
  async index(@GetUser('id') userId: string) {
    try {
      const settings = await this.adminSettingsService.index(userId);
      return settings;
    } catch (error) {
      throw error;
    }
  }

  @Post('/admin/settings')
  async store(@GetUser('id') userId: string, @Body() dto: SettingsDto) {
    try {
      const settings = await this.adminSettingsService.store(userId, dto);
      return settings;
    } catch (error) {
      throw error;
    }
  }
}
