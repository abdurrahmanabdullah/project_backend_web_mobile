import { MigrationInterface, QueryRunner } from 'typeorm';

export class CreateAppNotifications1750782563134 implements MigrationInterface {
  name = 'CreateAppNotifications1750782563134';

  public async up(queryRunner: QueryRunner): Promise<void> {
    await queryRunner.query(`CREATE TABLE "app_notifications" (
            "id" uuid NOT NULL, "user_id" uuid NOT NULL, "late_application_id" uuid NULL, "title" character varying NOT NULL, "message" text NOT NULL, "type" character varying NOT NULL, "is_read" character varying NOT NULL DEFAULT false, "created_at" TIMESTAMP NULL, "updated_at" TIMESTAMP NULL,
            "created_at" TIMESTAMP NOT NULL DEFAULT now(),
            "updated_at" TIMESTAMP NOT NULL DEFAULT now(),
            "deleted_at" TIMESTAMP
          )`);
  }

  public async down(queryRunner: QueryRunner): Promise<void> {
    await queryRunner.query(`DROP TABLE "app_notifications"`);
  }
}
