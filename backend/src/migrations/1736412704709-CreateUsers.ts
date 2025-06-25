import { MigrationInterface, QueryRunner } from 'typeorm';

export class CreateUsers1736412704709 implements MigrationInterface {
  name = 'CreateUsers1736412704709';

  public async up(queryRunner: QueryRunner): Promise<void> {
    await queryRunner.query(
      `CREATE TABLE "users" ("id" uuid NOT NULL DEFAULT uuid_generate_v4(), "name" character varying NOT NULL, "first_name" character varying, "last_name" character varying, "username" character varying NOT NULL, "email" character varying NOT NULL, "password" character varying, "role" character varying(50) NOT NULL DEFAULT 'user', "image" character varying, "bio" text, "is_active" boolean NOT NULL DEFAULT true, "email_verified" boolean NOT NULL DEFAULT false, "email_verified_at" TIMESTAMP, "email_verification_token" character varying(255), "reset_password_token" character varying(255), "refresh_token" character varying(255), "country_code" character varying(10), "language" character varying(10), "timezone" character varying(50), "created_at" TIMESTAMP NOT NULL DEFAULT now(), "updated_at" TIMESTAMP NOT NULL DEFAULT now(), "deleted_at" TIMESTAMP, CONSTRAINT "UQ_fe0bb3f6520ee0469504521e710" UNIQUE ("username"), CONSTRAINT "UQ_97672ac88f789774dd47f7c8be3" UNIQUE ("email"), CONSTRAINT "PK_a3ffb1c0c8416b9fc6f907b7433" PRIMARY KEY ("id"))`,
    );
  }

  public async down(queryRunner: QueryRunner): Promise<void> {
    await queryRunner.query(`DROP TABLE "users"`);
  }
}
