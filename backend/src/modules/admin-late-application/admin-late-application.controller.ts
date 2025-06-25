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
import { AdminLateApplicationService } from './admin-late-application.service';
import { LateApplicationIndexDto } from './dtos/late-application-index-dto.dto';

@Controller()
@UseGuards(JwtAuthGuard)
export class AdminLateApplicationController {
  constructor(
    private readonly adminLateApplicationService: AdminLateApplicationService,
  ) {}

  @Get('/admin/late-applications')
  async index(
    @GetUser('id') userId: string,
    @Body() dto: LateApplicationIndexDto,
  ) {
    try {
      const lateApplications = await this.adminLateApplicationService.index(
        userId,
        dto,
      );
      return lateApplications;
    } catch (error) {
      throw error;
    }
  }
}
