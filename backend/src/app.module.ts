import './common/polyfills/slow-buffer'; // keep first, see the file

import { AuthModule } from '@/auth/auth.module';
import { JwtAuthGuard } from '@/auth/guards/jwt-auth.guard';
import { AuthMiddleware } from '@/auth/middleware/auth.middleware';
import { MailModule } from '@/mail/mail.module';
import { UserModule } from '@/user/user.module';
import { UtilsModule } from '@/utils/utils.module';
import { MiddlewareConsumer, Module, NestModule } from '@nestjs/common';
import { ConfigModule, ConfigService } from '@nestjs/config';
import { APP_GUARD } from '@nestjs/core';
import { TypeOrmModule } from '@nestjs/typeorm';
import dataSource from '../typeorm.config';
import { UserEntitySubscriber } from './entities/user.subscriber';

import { AdminDashboardModule } from './modules/admin-dashboard/dashboard.module';
import { AdminAdminNotificationModule } from './modules/admin-notification/admin-notification.module';
import { AdminAdminStatusModule } from './modules/admin-status/admin-status.module';
import { AdminAdminStatusCreateModule } from './modules/admin-application-status-create/admin-status-create.module';
import { AdminAdminStatusEditModule } from './modules/admin-application-status-edit/admin-status-edit.module';
import { AdminAdminLateApplicationModule } from './modules/admin-late-application/admin-late-application.module';
import { AdminAdminUserModule } from './modules/admin-user/admin-user.module';
import { AdminAdminDepartmentModule } from './modules/admin-department/admin-department.module';
import { AdminAdminDepartmentCreateModule } from './modules/admin-department-create/admin-department-create.module';
import { AdminAdminDepartmentEditModule } from './modules/admin-department-edit/admin-department-edit.module';
import { AdminAdminDesignationModule } from './modules/admin-designation/admin-designation.module';
import { AdminAdminDesignationCreateModule } from './modules/admin-designation-create/admin-designation-create.module';
import { AdminAdminDesignationEditModule } from './modules/admin-designation-edit/admin-designation-edit.module';
import { AdminAdminWorkScheduleModule } from './modules/admin-work-schedule/admin-work-schedule.module';
import { AdminAdminWorkScheduleCreateModule } from './modules/admin-work-schedule-create/admin-work-schedule-create.module';
import { AdminAdminWorkScheduleEditModule } from './modules/admin-work-schedule-edit/admin-work-schedule-edit.module';
import { AdminAdminHolidayModule } from './modules/admin-holiday/admin-holiday.module';
import { AdminAdminHolidayCreateModule } from './modules/admin-holiday-create/admin-holiday-create.module';
import { AdminAdminHolidayEditModule } from './modules/admin-holiday-edit/admin-holiday-edit.module';
import { AdminAdminAttendanceModule } from './modules/admin-daily-attendance/admin-attendance.module';
import { AdminAdminSettingsModule } from './modules/admin-setting/admin-settings.module';
import { StatusEntitySubscriber } from './entities/status.subscriber';
import { WorkScheduleEntitySubscriber } from './entities/work-schedule.subscriber';
import { DepartmentEntitySubscriber } from './entities/department.subscriber';
import { DesignationEntitySubscriber } from './entities/designation.subscriber';
import { HolidayEntitySubscriber } from './entities/holiday.subscriber';
import { DailyAttendanceEntitySubscriber } from './entities/daily-attendance.subscriber';
import { LateApplicationEntitySubscriber } from './entities/late-application.subscriber';
import { AppNotificationEntitySubscriber } from './entities/app-notification.subscriber';
import { SettingEntitySubscriber } from './entities/setting.subscriber';
import { TargetsModule } from './modules/target/targets.module';
@Module({
  imports: [
    ConfigModule.forRoot({
      isGlobal: true,
    }),
    TypeOrmModule.forRootAsync({
      imports: [
        ConfigModule,
        AdminDashboardModule,
        AdminAdminNotificationModule,
        AdminAdminStatusModule,
        AdminAdminStatusCreateModule,
        AdminAdminStatusEditModule,
        AdminAdminLateApplicationModule,
        AdminAdminUserModule,
        AdminAdminDepartmentModule,
        AdminAdminDepartmentCreateModule,
        AdminAdminDepartmentEditModule,
        AdminAdminDesignationModule,
        AdminAdminDesignationCreateModule,
        AdminAdminDesignationEditModule,
        AdminAdminWorkScheduleModule,
        AdminAdminWorkScheduleCreateModule,
        AdminAdminWorkScheduleEditModule,
        AdminAdminHolidayModule,
        AdminAdminHolidayCreateModule,
        AdminAdminHolidayEditModule,
        AdminAdminAttendanceModule,
        AdminAdminSettingsModule,
        TargetsModule
      ],
      useFactory: async (configService: ConfigService) => ({
        ...dataSource.options,
        entities: [__dirname + '/**/*.entity{.ts,.js}'],
        subscribers: [
          UserEntitySubscriber,
          StatusEntitySubscriber,
          WorkScheduleEntitySubscriber,
          DepartmentEntitySubscriber,
          DesignationEntitySubscriber,
          HolidayEntitySubscriber,
          DailyAttendanceEntitySubscriber,
          LateApplicationEntitySubscriber,
          AppNotificationEntitySubscriber,
          SettingEntitySubscriber,
        ],
      }),
      inject: [ConfigService],
    }),
    // Feature modules
    MailModule,
    UtilsModule,

    AuthModule,
    UserModule,
  ],
  providers: [
    {
      provide: APP_GUARD,
      useClass: JwtAuthGuard,
    },
  ],
  exports: [],
})
export class AppModule implements NestModule {
  configure(consumer: MiddlewareConsumer) {
    consumer.apply(AuthMiddleware).forRoutes('*');
  }
}
