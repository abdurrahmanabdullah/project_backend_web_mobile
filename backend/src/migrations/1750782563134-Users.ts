import { MigrationInterface, QueryRunner } from 'typeorm';

export class CreateUsers1750782563134 implements MigrationInterface {
  name = 'CreateUsers1750782563134';

  public async up(queryRunner: QueryRunner): Promise<void> {
    await queryRunner.query(`CREATE TABLE "users" (
            "id" uuid NOT NULL, "name" character varying NOT NULL, "first_name" character varying NULL, "last_name" character varying NULL, "username" character varying NOT NULL UNIQUE, "email" character varying NOT NULL UNIQUE, "phone" character varying NOT NULL UNIQUE, "password" character varying NULL, "role" character varying NOT NULL DEFAULT 'user', "image" character varying NULL, "bio" text NULL, "is_active" boolean NOT NULL DEFAULT true, "email_verified" boolean NOT NULL DEFAULT false, "email_verified_at" TIMESTAMP NULL, "email_verification_token" character varying NULL, "reset_password_token" character varying NULL, "refresh_token" character varying NULL, "country_code" character varying NULL, "language" character varying NULL, "timezone" character varying NULL, "created_at" TIMESTAMP NOT NULL, "updated_at" TIMESTAMP NOT NULL, "deleted_at" TIMESTAMP NULL, "work_schedule_id" uuid NULL,
            "created_at" TIMESTAMP NOT NULL DEFAULT now(),
            "updated_at" TIMESTAMP NOT NULL DEFAULT now(),
            "deleted_at" TIMESTAMP
          )`);
  }

  public async down(queryRunner: QueryRunner): Promise<void> {
    await queryRunner.query(`DROP TABLE "users"`);
  }
}
