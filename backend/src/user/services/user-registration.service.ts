import { User } from '@/entities/user.entity';
import { StringUtilsService } from '@/utils/string-utils.service';
import { faker } from '@faker-js/faker';
import { ConflictException, Injectable } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import * as bcrypt from 'bcryptjs';
import { Repository } from 'typeorm';
import { v4 as uuidv4 } from 'uuid';

interface RegisterUserData {
  name: string;
  email: string;
  password?: string;
  image?: string;
  countryCode?: string;
  timezone?: string;
  token?: string;
  email_verified?: boolean;
  email_verified_at?: Date;
}

@Injectable()
export class UserRegistrationService {
  constructor(
    @InjectRepository(User)
    private userRepository: Repository<User>,
    protected readonly stringUtilsService: StringUtilsService,
  ) {}

  async registerUser(data: RegisterUserData): Promise<User> {
    const existingUser = await this.userRepository.findOne({
      where: { email: data.email },
    });

    if (existingUser) {
      throw new ConflictException('Email already exists');
    }

    const nameParts = data.name.split(' ');
    const username = await this.generateUniqueUsername(
      nameParts[0] + (nameParts.length > 1 ? nameParts[1] : ''),
    );

    const countUsers = await this.userRepository.count();
    const isFirstUserAdmin = countUsers === 0;

    const hashedPassword = data.password
      ? await bcrypt.hash(data.password, 10)
      : await bcrypt.hash(this.generateRandomPassword(), 10);

    const emailVerified = data.email_verified ?? false;

    const user = this.userRepository.create({
      name: data.name,
      first_name: nameParts[0] || '',
      last_name: nameParts.length > 1 ? nameParts.slice(1).join(' ') : '',
      username,
      email: data.email,
      password: hashedPassword,
      role: isFirstUserAdmin ? 'admin' : 'user',
      image: data.image || faker.image.avatar(),
      country_code: data.countryCode || faker.location.countryCode(),
      timezone: data.timezone || 'UTC',
      email_verified: emailVerified,
      email_verified_at: emailVerified
        ? (data.email_verified_at ?? new Date())
        : null,
      email_verification_token: emailVerified ? null : uuidv4(),
    });

    return this.userRepository.save(user);
  }

  private async generateUniqueUsername(baseUsername: string): Promise<string> {
    const username = this.stringUtilsService.toKebabCase(baseUsername);
    let count = 0;
    let finalUsername = username;

    while (
      await this.userRepository.findOne({ where: { username: finalUsername } })
    ) {
      count++;
      finalUsername = `${username}${count}`;
    }

    return finalUsername;
  }

  private generateRandomPassword(): string {
    return uuidv4();
  }
}
