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
import { AdminDesignationService } from './admin-designation.service';
import { DesignationIndexDto } from './dtos/designation-index-dto.dto';

@Controller()
@UseGuards(JwtAuthGuard)
export class AdminDesignationController {
  constructor(
    private readonly adminDesignationService: AdminDesignationService,
  ) {}

  @Get('/admin/designations')
  async index(@GetUser('id') userId: string, @Body() dto: DesignationIndexDto) {
    try {
      const designations = await this.adminDesignationService.index(
        userId,
        dto,
      );
      return designations;
    } catch (error) {
      throw error;
    }
  }

  @Delete('/admin/designations/:id')
  async delete(@GetUser('id') userId: string, @Param('id') id: string) {
    try {
      const designation = await this.adminDesignationService.delete(userId, id);
      return designation;
    } catch (error) {
      throw error;
    }
  }
}
