import { Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, Not } from 'typeorm';
import { Setting } from '@/entities/setting.entity';
import { SettingsDto } from './dtos/settings-dto.dto';

@Injectable()
export class AdminSettingsService {
  constructor(
    @InjectRepository(Setting)
    private readonly settingRepository: Repository<Setting>,
  ) {}

  async index(userId: string) {
    const settings = await this.settingRepository.findOne({
      select: {
        id: true,
        site_name: true,
        site_description: true,
        site_logo: true,
        site_favicon: true,
        contact_email: true,
        contact_phone: true,
      },
      where: {},
    });

    if (!settings) throw new NotFoundException('Setting not found');
    return settings;
  }

  async store(userId: string, param: SettingsDto) {
    const existingSettings = await this.settingRepository.findOne({
      select: {
        id: true,
      },
      where: {},
    });

    if (!existingSettings) throw new NotFoundException('Setting not found');
    const settings = await this.settingRepository.save({
      site_name: param.site_name,
      site_description: param.site_description,
      site_logo: param.site_logo,
      site_favicon: param.site_favicon,
      contact_email: param.contact_email,
      contact_phone: param.contact_phone,
    });
    return settings;
  }
}
