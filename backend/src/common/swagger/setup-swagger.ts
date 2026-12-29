import { INestApplication } from '@nestjs/common';
import { DocumentBuilder, SwaggerModule } from '@nestjs/swagger';

const TAGS: [name: string, description: string][] = [
  ['Authentication', 'Login, registration, password reset and tokens'],
  ['Users', 'Own profile, and user management'],
  ['Admin / Dashboard', 'Totals and recent activity'],
  ['Admin / Users', 'User list'],
  ['Admin / Attendances', 'Daily check-in and check-out records'],
  ['Admin / Late applications', 'Requests from employees who came late'],
  ['Admin / Departments', 'Departments'],
  ['Admin / Designations', 'Job titles, each inside a department'],
  ['Admin / Work schedules', 'Working hours'],
  ['Admin / Holidays', 'Holidays'],
  ['Admin / Statuses', 'Statuses for late applications'],
  ['Admin / Notifications', 'Notifications sent to users'],
  ['Admin / Settings', 'Site name, logo and contact details'],
];

/** Serves the docs at /api/docs and the raw OpenAPI file at /api/docs-json. */
export function setupSwagger(app: INestApplication) {
  const builder = new DocumentBuilder()
    .setTitle('Time & Attendance API')
    .setDescription(
      [
        'API for the attendance website and mobile app.',
        '',
        '**To try protected endpoints:**',
        '1. Run `POST /api/auth/login`.',
        '2. Copy `tokens.accessToken` from the response.',
        '3. Click **Authorize** and paste it, without the word "Bearer".',
      ].join('\n'),
    )
    .setVersion('1.0')
    .addBearerAuth();

  TAGS.forEach(([name, description]) => builder.addTag(name, description));

  const document = SwaggerModule.createDocument(app, builder.build());
  SwaggerModule.setup('api/docs', app, document, {
    customSiteTitle: 'Time & Attendance API',
    swaggerOptions: {
      persistAuthorization: true,
      docExpansion: 'none',
      filter: true,
    },
  });
}
