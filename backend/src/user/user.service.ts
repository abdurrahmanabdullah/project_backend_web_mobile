import { User } from '@/entities/user.entity';
import {
  ChangePasswordDto,
  UpdateProfileDto,
  UpdateUserDto,
} from '@/user/dto/';
import {
  BadRequestException,
  ConflictException,
  Injectable,
  Logger,
  NotFoundException,
} from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import * as bcrypt from 'bcryptjs';
import { Not, Repository } from 'typeorm';

@Injectable()
export class UserService {
  private readonly logger = new Logger(UserService.name);
  constructor(
    @InjectRepository(User)
    private userRepository: Repository<User>,
  ) {}

  async findAll({
    page = 1,
    limit = 10,
    search,
  }: {
    page: number;
    limit: number;
    search?: string;
  }) {
    const queryBuilder = this.userRepository.createQueryBuilder('users');

    if (search) {
      queryBuilder.where(
        'LOWER(users.name) LIKE LOWER(:search) OR LOWER(users.email) LIKE LOWER(:search) OR LOWER(users.username) LIKE LOWER(:search)',
        { search: `%${search}%` },
      );
    }

    const [users, total] = await queryBuilder
      .skip((page - 1) * limit)
      .take(limit)
      .orderBy('users.created_at', 'DESC')
      .getManyAndCount();

    return {
      users,
      meta: {
        total,
        page,
        limit,
        totalPages: Math.ceil(total / limit),
      },
    };
  }

  async findById(id: string) {
    const user = await this.userRepository.findOne({ where: { id } });
    if (!user) {
      throw new NotFoundException('User not found');
    }
    return user;
  }

  async update(id: string, updateUserDto: UpdateUserDto) {
    await this.findById(id);

    if (updateUserDto.email) {
      const existingUser = await this.userRepository.findOne({
        where: [{ email: updateUserDto.email }, { id: Not(id) }],
      });
      if (existingUser) {
        throw new ConflictException('Email already exists');
      }
    }

    if (updateUserDto.password) {
      updateUserDto.password = await bcrypt.hash(updateUserDto.password, 10);
    }

    await this.userRepository.update(id, updateUserDto);
    return this.findById(id);
  }

  async updateProfile(id: string, updateProfileDto: UpdateProfileDto) {
    await this.findById(id);

    return this.userRepository.update(id, updateProfileDto);
  }

  async changePassword(id: string, changePasswordDto: ChangePasswordDto) {
    const user = await this.userRepository.findOne({
      where: { id },
      select: ['id', 'password'],
    });

    if (!user) {
      throw new NotFoundException('User not found');
    }

    const isValid = await bcrypt.compare(
      changePasswordDto.currentPassword,
      user.password,
    );

    if (!isValid) {
      throw new BadRequestException('Current password is incorrect');
    }

    const hashedPassword = await bcrypt.hash(changePasswordDto.newPassword, 10);
    await this.userRepository.update(id, { password: hashedPassword });

    return { message: 'Password changed successfully' };
  }

  async deactivateUserAccount(userId: string) {
    // Ensure the user exists
    const user = await this.findById(userId);

    if (!user) {
      throw new NotFoundException('User not found');
    }

    // Update the user to mark them as inactive
    await this.userRepository.update(userId, { is_active: false });

    // Invalidate tokens or clear sensitive data
    await this.invalidateUserTokens(userId);

    this.logger.log(`User account with ID ${userId} deactivated successfully.`);
  }

  async invalidateUserTokens(userId: string) {
    await this.userRepository.update(userId, {
      refresh_token: null,
      reset_password_token: null,
      email_verification_token: null,
    });

    this.logger.log(`Tokens for user ID ${userId} invalidated.`);
  }

  async softDeleteUser(id: string) {
    await this.findById(id);
    await this.userRepository.softDelete(id);
  }
}
