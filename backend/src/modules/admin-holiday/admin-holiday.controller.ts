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
import {
  ApiList,
  ApiProtected,
  ApiRemove,
} from '@/common/swagger/api-docs.decorators';
import { examples } from '@/common/swagger/examples';
import { AdminHolidayService } from './admin-holiday.service';
import { HolidayIndexDto } from './dtos/holiday-index-dto.dto';

@ApiProtected('Admin / Holidays')
@Controller()
@UseGuards(JwtAuthGuard)
export class AdminHolidayController {
  constructor(private readonly adminHolidayService: AdminHolidayService) {}

  @Get('/admin/holidays')
  @ApiList('holidays', examples.holiday.list)
  async index(
    @GetUser('id') userId: string,
    @ListParams() dto: HolidayIndexDto,
  ) {
    try {
      const holidays = await this.adminHolidayService.index(userId, dto);
      return holidays;
    } catch (error) {
      throw error;
    }
  }

  @Delete('/admin/holidays/:id')
  @ApiRemove('holiday', examples.holiday.removed)
  async delete(@GetUser('id') userId: string, @Param('id') id: string) {
    try {
      const holiday = await this.adminHolidayService.delete(userId, id);
      return holiday;
    } catch (error) {
      throw error;
    }
  }
}
