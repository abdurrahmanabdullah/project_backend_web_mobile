// src/auth/dto/index.ts
import { Match } from '@/common/decorators/match.decorator';
import { ApiProperty } from '@nestjs/swagger';
import { IsEmail, IsString, MinLength } from 'class-validator';

export class LoginDto {
  @ApiProperty({ example: 'user@example.com', description: 'Email address' })
  @IsEmail()
  email: string;

  @ApiProperty({ example: 'password123', description: 'User password' })
  @IsString()
  @MinLength(6)
  password: string;
}

export class RegisterDto {
  @ApiProperty({ example: 'John Doe', description: 'Full name of the user' })
  @IsString()
  @MinLength(2)
  name: string;

  @ApiProperty({
    example: 'user@example.com',
    description: 'Email address of the user',
  })
  @IsEmail()
  email: string;

  @ApiProperty({
    example: 'password123',
    description: 'User password (min 6 characters)',
  })
  @IsString()
  @MinLength(6)
  password: string;

  @ApiProperty({
    example: 'password123',
    description: 'Confirmation of the password',
  })
  @IsString()
  @MinLength(6)
  @Match('password', { message: 'Passwords do not match' })
  password_confirmation: string;
}

export class ForgotPasswordDto {
  @ApiProperty({
    example: 'user@example.com',
    description: 'Registered email address of the user',
  })
  @IsEmail()
  email: string;
}

export class ResetPasswordDto {
  @ApiProperty({ example: 'reset-token', description: 'Password reset token' })
  @IsString()
  token: string;

  @ApiProperty({
    example: 'user@example.com',
    description: 'Email address of the user',
  })
  @IsEmail()
  email: string;

  @ApiProperty({
    example: 'newpassword123',
    description: 'New password (min 6 characters)',
  })
  @IsString()
  @MinLength(6)
  password: string;

  @ApiProperty({
    example: 'newpassword123',
    description: 'Confirmation of the new password',
  })
  @IsString()
  @MinLength(6)
  @Match('password', { message: 'Passwords do not match' })
  password_confirmation: string;
}

export class VerifyEmailDto {
  @ApiProperty({
    example: 'verification-token',
    description: 'Email verification token',
  })
  @IsString()
  token: string;

  @ApiProperty({ example: 'user-id', description: 'Unique ID of the user' })
  @IsString()
  id: string;
}
