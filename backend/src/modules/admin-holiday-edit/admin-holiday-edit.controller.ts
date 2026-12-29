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
  ApiEditForm,
  ApiProtected,
  ApiUpdate,
} from '@/common/swagger/api-docs.decorators';
import { examples } from '@/common/swagger/examples';
import { AdminHolidayEditService } from './admin-holiday-edit.service';
import { HolidayEditDto } from './dtos/holiday-edit-dto.dto';

@ApiProtected('Admin / Holidays')
@Controller()
@UseGuards(JwtAuthGuard)
export class AdminHolidayEditController {
  constructor(
    private readonly adminHolidayEditService: AdminHolidayEditService,
  ) {}

  @Get('/admin/holidays/edit/:id')
  @ApiEditForm('holiday', examples.holiday.form)
  async index(@GetUser('id') userId: string, @Param('id') id: string) {
    try {
      const holiday = await this.adminHolidayEditService.index(userId, id);
      return holiday;
    } catch (error) {
      throw error;
    }
  }

  @Put('/admin/holidays/edit/:id')
  @ApiUpdate('holiday')
  async edit(
    @GetUser('id') userId: string,
    @Param('id') id: string,
    @Body() dto: HolidayEditDto,
  ) {
    try {
      const holiday = await this.adminHolidayEditService.edit(userId, id, dto);
      return holiday;
    } catch (error) {
      throw error;
    }
  }
}
