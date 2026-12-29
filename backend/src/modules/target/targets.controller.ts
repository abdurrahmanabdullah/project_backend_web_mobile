
import {
    Body,
    Controller,
    Get,
    Post,
} from '@nestjs/common';

import { CreateTargetDto } from './dtos/create-target.dto';
import { TargetsService } from './targets.service';

@Controller('targets')
export class TargetsController {
  constructor(
    private readonly targetsService: TargetsService,
  ) {}

  @Post()
  async create(@Body() dto: CreateTargetDto) {
    return this.targetsService.create(dto);
  }

  @Get()
  async findAll() {
    return this.targetsService.findAll();
  }
}
