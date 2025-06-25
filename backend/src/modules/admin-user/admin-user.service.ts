import { Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, Not } from 'typeorm';
import { User } from '@/entities/user.entity';
import { UserIndexDto } from './dtos/user-index-dto.dto';

@Injectable()
export class AdminUserService {
  constructor(
    @InjectRepository(User)
    private readonly userRepository: Repository<User>,
  ) {}

  async index(userId: string, param: UserIndexDto) {
    const page = param.page || 1;
    const limit = param.limit || 10;

    const users = await this.userRepository.find({
      select: {
        id: true,
        name: true,
        email: true,
        username: true,
        role: true,
        is_active: true,
        created_at: true,
      },
      where: {},
      skip: (Number(page) - 1) * Number(limit),
      take: Number(limit),
    });
    return users;
  }
}
