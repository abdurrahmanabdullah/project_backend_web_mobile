import { GetUser } from '@/auth/decorators/get-user.decorator';
import { Roles } from '@/auth/decorators/roles.decorator';
import { Role } from '@/auth/enums/role.enum';
import { JwtAuthGuard } from '@/auth/guards/jwt-auth.guard';
import { RolesGuard } from '@/auth/guards/roles.guard';
import {
  ChangePasswordDto,
  FindAllUsersDto,
  UpdateProfileDto,
  UpdateUserDto,
} from '@/user/dto/';
import { UserService } from '@/user/user.service';
import {
  Body,
  Controller,
  Delete,
  Get,
  HttpCode,
  HttpStatus,
  Param,
  ParseUUIDPipe,
  Put,
  Query,
  UseGuards,
  ValidationPipe,
} from '@nestjs/common';
import { ApiOperation, ApiResponse, ApiTags } from '@nestjs/swagger';

@ApiTags('Users')
@Controller('users')
@UseGuards(JwtAuthGuard, RolesGuard)
export class UserController {
  constructor(private readonly userService: UserService) {}

  @Get('me')
  @Roles(Role.USER, Role.ADMIN)
  @ApiOperation({ summary: 'Retrieve profile of the logged-in user' })
  @ApiResponse({
    status: 200,
    description: 'Profile of the logged-in user',
    schema: {
      example: {
        id: '123e4567-e89b-12d3-a456-426614174000',
        email: 'user@example.com',
        name: 'John Doe',
        role: 'USER',
        image: null,
        email_verified: true,
        created_at: '2023-12-01T10:00:00Z',
        first_name: 'John',
        last_name: 'Doe',
        country_code: 'US',
        language: 'en',
        timezone: 'America/New_York',
      },
    },
  })
  async getProfile(@GetUser() user) {
    return this.userService.findById(user.id);
  }

  @Put('me')
  @Roles(Role.USER, Role.ADMIN)
  @ApiOperation({ summary: 'Update profile of the logged-in user' })
  @ApiResponse({
    status: 200,
    description: 'Updated profile details',
    schema: {
      example: {
        id: '123e4567-e89b-12d3-a456-426614174000',
        email: 'user@example.com',
        name: 'John Doe',
        image: 'https://example.com/photo.jpg',
        first_name: 'John',
        last_name: 'Doe',
        country_code: 'US',
        language: 'en',
        timezone: 'America/New_York',
      },
    },
  })
  async updateProfile(
    @GetUser('id') userId: string,
    @Body() updateProfileDto: UpdateProfileDto,
  ) {
    return this.userService.updateProfile(userId, updateProfileDto);
  }

  @Put('deactivate')
  @Roles(Role.USER)
  @ApiOperation({ summary: 'Deactivate the authenticated user account' })
  @ApiResponse({
    status: 200,
    description: 'User account deactivated successfully',
    schema: {
      example: { message: 'User account deactivated successfully' },
    },
  })
  async deactivateAccount(@GetUser('id') userId: string) {
    await this.userService.deactivateUserAccount(userId);
    return { message: 'User account deactivated successfully' };
  }

  @Put('me/password')
  @Roles(Role.USER, Role.ADMIN)
  @ApiOperation({ summary: 'Change password of the logged-in user' })
  @ApiResponse({
    status: 200,
    description: 'Password changed successfully',
    schema: {
      example: { message: 'Password changed successfully' },
    },
  })
  @HttpCode(HttpStatus.OK)
  async changePassword(
    @GetUser('id') userId: string,
    @Body() changePasswordDto: ChangePasswordDto,
  ) {
    return this.userService.changePassword(userId, changePasswordDto);
  }

  @Get()
  @Roles(Role.ADMIN)
  @ApiOperation({
    summary: 'Retrieve a list of users with pagination and search',
  })
  @ApiResponse({
    status: 200,
    description: 'List of users with metadata',
    schema: {
      example: {
        users: [
          {
            id: '1',
            name: 'John Doe',
            email: 'john@example.com',
            role: 'USER',
            image: null,
            email_verified: true,
            created_at: '2023-12-01T10:00:00Z',
            first_name: 'John',
            last_name: 'Doe',
            country_code: 'US',
            language: 'en',
            timezone: 'America/New_York',
          },
        ],
        meta: {
          total: 100,
          page: 1,
          limit: 10,
          totalPages: 10,
        },
      },
    },
  })
  async findAll(@Query(ValidationPipe) query: FindAllUsersDto) {
    return this.userService.findAll(query);
  }

  @Get(':id')
  @Roles(Role.ADMIN)
  @ApiOperation({ summary: 'Retrieve details of a specific user by ID' })
  @ApiResponse({
    status: 200,
    description: 'Details of the user',
    schema: {
      example: {
        id: '123e4567-e89b-12d3-a456-426614174000',
        email: 'user@example.com',
        name: 'John Doe',
        role: 'USER',
        image: null,
        email_verified: true,
        created_at: '2023-12-01T10:00:00Z',
        first_name: 'John',
        last_name: 'Doe',
        country_code: 'US',
        language: 'en',
        timezone: 'America/New_York',
      },
    },
  })
  async findOne(@Param('id', ParseUUIDPipe) id: string) {
    return this.userService.findById(id);
  }

  @Put(':id')
  @Roles(Role.ADMIN)
  @ApiOperation({ summary: 'Update details of a specific user by ID' })
  @ApiResponse({
    status: 200,
    description: 'Updated user details',
    schema: {
      example: {
        id: '123e4567-e89b-12d3-a456-426614174000',
        email: 'updated@example.com',
        name: 'Updated Name',
        role: 'USER',
        image: 'https://example.com/photo.jpg',
        first_name: 'Updated',
        last_name: 'Name',
        country_code: 'US',
        language: 'en',
        timezone: 'America/New_York',
      },
    },
  })
  async update(
    @Param('id', ParseUUIDPipe) id: string,
    @Body() updateUserDto: UpdateUserDto,
  ) {
    return this.userService.update(id, updateUserDto);
  }

  @Delete(':id')
  @Roles(Role.ADMIN)
  @ApiOperation({ summary: 'Soft delete a specific user by ID' })
  @ApiResponse({
    status: 200,
    description: 'User soft deleted successfully',
    schema: {
      example: { message: 'User soft deleted successfully' },
    },
  })
  async delete(@Param('id', ParseUUIDPipe) id: string) {
    await this.userService.softDeleteUser(id);
    return { message: 'User soft deleted successfully' };
  }
}
