import { MailService } from '@/mail/mail.service';
import { UserRegistrationService } from '@/user/services/user-registration.service';
import { Injectable, UnauthorizedException } from '@nestjs/common';
import { JwtService } from '@nestjs/jwt';
import { InjectRepository } from '@nestjs/typeorm';
import * as bcrypt from 'bcryptjs';
import { Repository } from 'typeorm';
import { v4 as uuidv4 } from 'uuid';
import { User } from '../entities/user.entity';
import {
  LoginDto,
  RegisterDto,
  ResetPasswordDto,
  VerifyEmailDto,
} from './dtos';
import { AuthTokens, LoginResponse } from './interfaces';

@Injectable()
export class AuthService {
  constructor(
    @InjectRepository(User)
    private readonly userRepository: Repository<User>,
    private readonly jwtService: JwtService,
    private readonly mailService: MailService,
    private readonly userRegistrationService: UserRegistrationService,
  ) {}

  async generateAuthTokens(
    userId: string,
    email: string,
    role: string,
  ): Promise<AuthTokens> {
    const accessToken = await this.jwtService.signAsync(
      { sub: userId, email, role },
      { expiresIn: '1d' },
    );

    const refresh_token = await this.jwtService.signAsync(
      { sub: userId },
      { expiresIn: '30d' },
    );

    const refresh_tokenHash = await bcrypt.hash(refresh_token, 10);
    await this.userRepository.update(userId, {
      refresh_token: refresh_tokenHash,
    });

    return { accessToken, refresh_token };
  }

  async validateUser(email: string, password: string): Promise<any> {
    const user = await this.userRepository.findOne({
      where: { email, is_active: true },
      select: [
        'id',
        'email',
        'password',
        'name',
        'role',
        'email_verified',
        'image',
      ],
    });

    if (!user) {
      throw new UnauthorizedException('Invalid email or password');
    }

    const isMatch = await bcrypt.compare(password, user.password);
    if (!isMatch) {
      throw new UnauthorizedException('Invalid email or password');
    }

    const { password: _, ...result } = user;
    return result;
  }

  async login(loginDto: LoginDto): Promise<LoginResponse> {
    const user = await this.userRepository.findOne({
      where: { email: loginDto.email, is_active: true },
      select: [
        'id',
        'email',
        'password',
        'name',
        'role',
        'email_verified',
        'image',
      ],
    });

    if (!user) {
      throw new UnauthorizedException('Invalid email or password');
    }

    const isMatch = await bcrypt.compare(loginDto.password, user.password);
    if (!isMatch) {
      throw new UnauthorizedException('Invalid email or password');
    }

    if (!user.email_verified) {
      throw new UnauthorizedException('Please verify your email first');
    }

    const tokens = await this.generateAuthTokens(
      user.id,
      user.email,
      user.role,
    );

    return {
      user: {
        id: user.id,
        email: user.email,
        name: user.name,
        role: user.role,
        image: user.image,
      },
      tokens,
    };
  }

  async register(registerDto: RegisterDto) {
    const user = await this.userRegistrationService.registerUser({
      name: registerDto.name,
      email: registerDto.email,
      password: registerDto.password,
      email_verified: process.env.NODE_ENV !== 'production',
      email_verified_at:
        process.env.NODE_ENV !== 'production' ? new Date() : null,
    });

    if (
      process.env.NODE_ENV === 'production' &&
      user.email_verification_token
    ) {
      await this.mailService.sendVerificationEmail(
        user.email,
        user.email_verification_token,
        user.id,
      );
    }

    return { message: 'Registration successful. Please verify your email.' };
  }

  async forgotPassword(email: string) {
    const user = await this.userRepository.findOne({
      where: { email, is_active: true },
    });

    if (user) {
      const token = uuidv4();
      await this.userRepository.update(user.id, {
        reset_password_token: token,
      });
      await this.mailService.sendPasswordResetEmail(email, token);
    }

    return {
      message:
        'If your email is registered, you will receive reset instructions.',
    };
  }

  async resetPassword(resetPasswordDto: ResetPasswordDto) {
    const user = await this.userRepository.findOne({
      where: {
        email: resetPasswordDto.email,
        reset_password_token: resetPasswordDto.token,
        is_active: true,
      },
    });

    if (!user) {
      throw new UnauthorizedException('Invalid token');
    }

    const hashedPassword = await bcrypt.hash(resetPasswordDto.password, 10);

    await this.userRepository.update(user.id, {
      password: hashedPassword,
      reset_password_token: null,
    });

    return { message: 'Password has been reset successfully' };
  }

  async verifyEmail(verifyEmailDto: VerifyEmailDto) {
    const user = await this.userRepository.findOne({
      where: {
        id: verifyEmailDto.id,
        email_verification_token: verifyEmailDto.token,
        is_active: true,
      },
    });

    if (!user) {
      throw new UnauthorizedException('Invalid verification token');
    }

    await this.userRepository.update(user.id, {
      email_verified: true,
      email_verification_token: null,
      email_verified_at: new Date(),
    });

    return { message: 'Email verified successfully' };
  }

  async refresh_token(
    userId: string,
    refresh_token: string,
  ): Promise<AuthTokens> {
    const user = await this.userRepository.findOne({
      where: { id: userId, is_active: true },
      select: ['id', 'email', 'role', 'refresh_token'],
    });

    if (!user || !user.refresh_token) {
      throw new UnauthorizedException('Invalid refresh token');
    }

    const refresh_tokenMatches = await bcrypt.compare(
      refresh_token,
      user.refresh_token,
    );
    if (!refresh_tokenMatches) {
      throw new UnauthorizedException('Invalid refresh token');
    }

    return this.generateAuthTokens(user.id, user.email, user.role);
  }

  async logout(userId: string): Promise<void> {
    await this.userRepository.update(userId, { refresh_token: null });
  }
}
