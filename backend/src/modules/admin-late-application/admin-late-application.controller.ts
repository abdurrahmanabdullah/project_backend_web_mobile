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
import { AdminLateApplicationService } from './admin-late-application.service';
import { LateApplicationIndexDto } from './dtos/late-application-index-dto.dto';

@ApiProtected('Admin / Late applications')
@Controller()
@UseGuards(JwtAuthGuard)
export class AdminLateApplicationController {
  constructor(
    private readonly adminLateApplicationService: AdminLateApplicationService,
  ) {}

  @Get('/admin/late-applications')
  @ApiList('late applications', examples.lateApplication.list)
  async index(
    @GetUser('id') userId: string,
    @ListParams() dto: LateApplicationIndexDto,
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
