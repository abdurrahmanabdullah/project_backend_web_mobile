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
  ApiProtected,
  ApiRead,
  ApiSaveSettings,
} from '@/common/swagger/api-docs.decorators';
import { examples } from '@/common/swagger/examples';
import { AdminSettingsService } from './admin-settings.service';
import { SettingsDto } from './dtos/settings-dto.dto';

@ApiProtected('Admin / Settings')
@Controller()
@UseGuards(JwtAuthGuard)
export class AdminSettingsController {
  constructor(private readonly adminSettingsService: AdminSettingsService) {}

  @Get('/admin/settings')
  @ApiRead('Get the site settings', examples.settings.form)
  async index(@GetUser('id') userId: string) {
    try {
      const settings = await this.adminSettingsService.index(userId);
      return settings;
    } catch (error) {
      throw error;
    }
  }

  @Post('/admin/settings')
  @ApiSaveSettings(examples.settings.created)
  async store(@GetUser('id') userId: string, @Body() dto: SettingsDto) {
    try {
      const settings = await this.adminSettingsService.store(userId, dto);
      return settings;
    } catch (error) {
      throw error;
    }
  }
}
