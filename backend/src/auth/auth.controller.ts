import {
  Body,
  ConflictException,
  Controller,
  Get,
  HttpException,
  HttpStatus,
  Post,
  Res,
  UseGuards,
} from '@nestjs/common';
import {
  ApiBearerAuth,
  ApiBody,
  ApiOperation,
  ApiResponse,
  ApiTags,
} from '@nestjs/swagger';
import { Response } from 'express';
import { AuthService } from './auth.service';
import { GetUser } from './decorators/get-user.decorator';
import { Public } from './decorators/public.decorator';
import {
  ForgotPasswordDto,
  LoginDto,
  RegisterDto,
  ResetPasswordDto,
  VerifyEmailDto,
} from './dtos';
import { JwtAuthGuard } from './guards/jwt-auth.guard';

@ApiTags('Authentication')
@Controller('auth')
export class AuthController {
  constructor(private readonly authService: AuthService) {}

  @Public()
  @Post('login')
  @ApiOperation({ summary: 'User login' })
  @ApiBody({ type: LoginDto })
  @ApiResponse({
    status: 201,
    description: 'User logged in successfully',
    schema: {
      example: {
        user: {
          id: '1',
          email: 'user@example.com',
          name: 'John Doe',
          role: 'user',
          image: null,
        },
        tokens: {
          accessToken: 'jwt-access-token',
          refresh_token: 'jwt-refresh-token',
        },
      },
    },
  })
  @ApiResponse({ status: 401, description: 'Invalid credentials' })
  async login(@Body() loginDto: LoginDto) {
    try {
      return this.authService.login(loginDto);
    } catch (error) {
      throw error;
    }
  }

  @Public()
  @Post('register')
  @ApiOperation({ summary: 'User registration' })
  @ApiBody({ type: RegisterDto })
  @ApiResponse({ status: 201, description: 'Registration successful' })
  async register(@Body() registerDto: RegisterDto) {
    try {
      await this.authService.register(registerDto);
      return { message: 'Registration successful' };
    } catch (error) {
      if (error instanceof ConflictException) {
        throw new HttpException(
          {
            message: error.message,
            statusCode: HttpStatus.CONFLICT,
          },
          HttpStatus.CONFLICT,
        );
      }
      throw error;
    }
  }

  @Public()
  @Post('forgot-password')
  @ApiOperation({ summary: 'Forgot password' })
  @ApiBody({ type: ForgotPasswordDto })
  @ApiResponse({
    status: 201,
    description: 'Reset instructions sent (if email is registered)',
  })
  async forgotPassword(@Body() forgotPasswordDto: ForgotPasswordDto) {
    try {
      return this.authService.forgotPassword(forgotPasswordDto.email);
    } catch (error) {
      throw error;
    }
  }

  @Public()
  @Post('reset-password')
  @ApiOperation({ summary: 'Reset password' })
  @ApiBody({ type: ResetPasswordDto })
  @ApiResponse({ status: 201, description: 'Password reset successfully' })
  @ApiResponse({ status: 401, description: 'Invalid token' })
  async resetPassword(@Body() resetPasswordDto: ResetPasswordDto) {
    try {
      return this.authService.resetPassword(resetPasswordDto);
    } catch (error) {
      throw error;
    }
  }

  @Public()
  @Post('verify-email')
  @ApiOperation({ summary: 'Verify email' })
  @ApiBody({ type: VerifyEmailDto })
  @ApiResponse({ status: 201, description: 'Email verified successfully' })
  @ApiResponse({ status: 401, description: 'Invalid verification token' })
  async verifyEmail(@Body() verifyEmailDto: VerifyEmailDto) {
    try {
      return this.authService.verifyEmail(verifyEmailDto);
    } catch (error) {
      throw error;
    }
  }

  @UseGuards(JwtAuthGuard)
  @Get('me')
  @ApiOperation({ summary: 'Get user profile' })
  @ApiBearerAuth()
  @ApiResponse({
    status: 200,
    description: 'Authenticated user profile',
    schema: {
      example: {
        id: '1',
        email: 'user@example.com',
        name: 'John Doe',
        role: 'user',
        image: null,
      },
    },
  })
  getProfile(@GetUser() user) {
    try {
      return user;
    } catch (error) {
      throw error;
    }
  }

  @UseGuards(JwtAuthGuard)
  @Post('logout')
  @ApiOperation({ summary: 'User logout' })
  @ApiBearerAuth()
  @ApiResponse({ status: 201, description: 'Logged out successfully' })
  async logout(@GetUser() user, @Res() res: Response) {
    await this.authService.logout(user.id);
    res.clearCookie('token');
    try {
      return res.json({ message: 'Logged out successfully' });
    } catch (error) {
      throw error;
    }
  }

  @UseGuards(JwtAuthGuard)
  @Post('refresh-token')
  @ApiOperation({ summary: 'Refresh access token' })
  @ApiBody({
    schema: {
      type: 'object',
      required: ['refresh_token'],
      properties: {
        refresh_token: { type: 'string', example: 'jwt-refresh-token' },
      },
    },
  })
  @ApiBearerAuth()
  @ApiResponse({
    status: 201,
    description: 'New tokens generated',
    schema: {
      example: {
        accessToken: 'new-jwt-access-token',
        refresh_token: 'new-jwt-refresh-token',
      },
    },
  })
  @ApiResponse({ status: 401, description: 'Invalid refresh token' })
  async refresh_token(
    @GetUser() user,
    @Body('refresh_token') refresh_token: string,
  ) {
    try {
      return this.authService.refresh_token(user.id, refresh_token);
    } catch (error) {
      throw error;
    }
  }
}
