import { MigrationInterface, QueryRunner } from 'typeorm';

export class InitialSchema1750782563134 implements MigrationInterface {
  name = 'InitialSchema1750782563134';

  public async up(queryRunner: QueryRunner): Promise<void> {
    // Databases created with schema:sync already have these tables.
    // Skip them, so TypeORM only records this migration as done.
    if (await queryRunner.hasTable('users')) return;

    await queryRunner.query(`
            CREATE TABLE "daily_attendances" (
                "id" uuid NOT NULL DEFAULT uuid_generate_v4(),
                "user_id" uuid NOT NULL,
                "date" character varying NOT NULL,
                "status" character varying NOT NULL,
                "check_in_time" character varying,
                "check_out_time" character varying,
                "created_at" TIMESTAMP NOT NULL DEFAULT now(),
                "updated_at" TIMESTAMP NOT NULL DEFAULT now(),
                "deleted_at" TIMESTAMP,
                CONSTRAINT "PK_32756f404a472f0cbbd978c7ae5" PRIMARY KEY ("id")
            )
        `);
    await queryRunner.query(`
            CREATE TABLE "app_notifications" (
                "id" uuid NOT NULL DEFAULT uuid_generate_v4(),
                "user_id" uuid NOT NULL,
                "late_application_id" uuid,
                "title" character varying NOT NULL,
                "message" text NOT NULL,
                "type" character varying NOT NULL,
                "is_read" character varying NOT NULL DEFAULT false,
                "created_at" TIMESTAMP NOT NULL DEFAULT now(),
                "updated_at" TIMESTAMP NOT NULL DEFAULT now(),
                CONSTRAINT "PK_4ff08fe3c2ebf2593490403bbe0" PRIMARY KEY ("id")
            )
        `);
    await queryRunner.query(`
            CREATE TABLE "statuses" (
                "id" uuid NOT NULL DEFAULT uuid_generate_v4(),
                "name" character varying NOT NULL,
                "created_at" TIMESTAMP NOT NULL DEFAULT now(),
                "updated_at" TIMESTAMP NOT NULL DEFAULT now(),
                CONSTRAINT "PK_2fd3770acdb67736f1a3e3d5399" PRIMARY KEY ("id")
            )
        `);
    await queryRunner.query(`
            CREATE TABLE "late_applications" (
                "id" uuid NOT NULL DEFAULT uuid_generate_v4(),
                "user_id" uuid NOT NULL,
                "date" character varying NOT NULL,
                "reason" text NOT NULL,
                "status_id" uuid NOT NULL,
                "created_at" TIMESTAMP NOT NULL DEFAULT now(),
                "updated_at" TIMESTAMP NOT NULL DEFAULT now(),
                "deleted_at" TIMESTAMP,
                CONSTRAINT "PK_2566850fba1c6c6f8a69cc507bd" PRIMARY KEY ("id")
            )
        `);
    await queryRunner.query(`
            CREATE TABLE "designations" (
                "id" uuid NOT NULL DEFAULT uuid_generate_v4(),
                "department_id" uuid NOT NULL,
                "name" character varying NOT NULL,
                "created_at" TIMESTAMP NOT NULL DEFAULT now(),
                "updated_at" TIMESTAMP NOT NULL DEFAULT now(),
                "deleted_at" TIMESTAMP,
                CONSTRAINT "PK_a0f024b99b1491a03fc421858ea" PRIMARY KEY ("id")
            )
        `);
    await queryRunner.query(`
            CREATE TABLE "departments" (
                "id" uuid NOT NULL DEFAULT uuid_generate_v4(),
                "name" character varying NOT NULL,
                "created_at" TIMESTAMP NOT NULL DEFAULT now(),
                "updated_at" TIMESTAMP NOT NULL DEFAULT now(),
                "deleted_at" TIMESTAMP,
                CONSTRAINT "PK_839517a681a86bb84cbcc6a1e9d" PRIMARY KEY ("id")
            )
        `);
    await queryRunner.query(`
            CREATE TABLE "work_schedules" (
                "id" uuid NOT NULL DEFAULT uuid_generate_v4(),
                "name" character varying NOT NULL,
                "start_time" character varying NOT NULL,
                "end_time" character varying NOT NULL,
                "break_duration_minutes" character varying NOT NULL,
                "created_at" TIMESTAMP NOT NULL DEFAULT now(),
                "updated_at" TIMESTAMP NOT NULL DEFAULT now(),
                "deleted_at" TIMESTAMP,
                CONSTRAINT "PK_f5251879700e5ca0d2e353fa34f" PRIMARY KEY ("id")
            )
        `);
    await queryRunner.query(`
            CREATE TABLE "users" (
                "id" uuid NOT NULL DEFAULT uuid_generate_v4(),
                "name" character varying NOT NULL,
                "first_name" character varying,
                "last_name" character varying,
                "username" character varying NOT NULL,
                "email" character varying NOT NULL,
                "phone" character varying NOT NULL,
                "password" character varying,
                "role" character varying NOT NULL DEFAULT 'user',
                "image" character varying,
                "bio" text,
                "is_active" boolean NOT NULL DEFAULT true,
                "email_verified" boolean NOT NULL DEFAULT false,
                "email_verified_at" TIMESTAMP,
                "email_verification_token" character varying,
                "reset_password_token" character varying,
                "refresh_token" character varying,
                "country_code" character varying,
                "language" character varying,
                "timezone" character varying,
                "work_schedule_id" uuid,
                "created_at" TIMESTAMP NOT NULL DEFAULT now(),
                "updated_at" TIMESTAMP NOT NULL DEFAULT now(),
                "deleted_at" TIMESTAMP,
                "department_id" uuid,
                "designation_id" uuid,
                CONSTRAINT "UQ_fe0bb3f6520ee0469504521e710" UNIQUE ("username"),
                CONSTRAINT "UQ_97672ac88f789774dd47f7c8be3" UNIQUE ("email"),
                CONSTRAINT "UQ_a000cca60bcf04454e727699490" UNIQUE ("phone"),
                CONSTRAINT "PK_a3ffb1c0c8416b9fc6f907b7433" PRIMARY KEY ("id")
            )
        `);
    await queryRunner.query(`
            CREATE TABLE "holidays" (
                "id" uuid NOT NULL DEFAULT uuid_generate_v4(),
                "name" character varying NOT NULL,
                "date" character varying NOT NULL,
                "created_at" TIMESTAMP NOT NULL DEFAULT now(),
                "updated_at" TIMESTAMP NOT NULL DEFAULT now(),
                "deleted_at" TIMESTAMP,
                CONSTRAINT "PK_3646bdd4c3817d954d830881dfe" PRIMARY KEY ("id")
            )
        `);
    await queryRunner.query(`
            CREATE TABLE "settings" (
                "id" uuid NOT NULL DEFAULT uuid_generate_v4(),
                "site_name" character varying NOT NULL,
                "site_description" text,
                "site_logo" character varying,
                "site_favicon" character varying,
                "contact_email" character varying,
                "contact_phone" character varying,
                "created_at" TIMESTAMP NOT NULL DEFAULT now(),
                "updated_at" TIMESTAMP NOT NULL DEFAULT now(),
                CONSTRAINT "PK_0669fe20e252eb692bf4d344975" PRIMARY KEY ("id")
            )
        `);
    await queryRunner.query(`
            ALTER TABLE "daily_attendances"
            ADD CONSTRAINT "FK_4f46ed7e74cf4467e4aaf069bdd" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE NO ACTION ON UPDATE NO ACTION
        `);
    await queryRunner.query(`
            ALTER TABLE "app_notifications"
            ADD CONSTRAINT "FK_8bcc01715bbea6fed4bc654cb93" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE NO ACTION ON UPDATE NO ACTION
        `);
    await queryRunner.query(`
            ALTER TABLE "app_notifications"
            ADD CONSTRAINT "FK_d58a17daea94b5f6f18d4ce9cf5" FOREIGN KEY ("late_application_id") REFERENCES "late_applications"("id") ON DELETE NO ACTION ON UPDATE NO ACTION
        `);
    await queryRunner.query(`
            ALTER TABLE "late_applications"
            ADD CONSTRAINT "FK_debb568119494dbca325c5a0d9f" FOREIGN KEY ("user_id") REFERENCES "users"("id") ON DELETE NO ACTION ON UPDATE NO ACTION
        `);
    await queryRunner.query(`
            ALTER TABLE "late_applications"
            ADD CONSTRAINT "FK_fc72b8f9875aaa4c3c4dcc64bec" FOREIGN KEY ("status_id") REFERENCES "statuses"("id") ON DELETE NO ACTION ON UPDATE NO ACTION
        `);
    await queryRunner.query(`
            ALTER TABLE "designations"
            ADD CONSTRAINT "FK_97884615dba807341722aa7aa4b" FOREIGN KEY ("department_id") REFERENCES "departments"("id") ON DELETE NO ACTION ON UPDATE NO ACTION
        `);
    await queryRunner.query(`
            ALTER TABLE "users"
            ADD CONSTRAINT "FK_0921d1972cf861d568f5271cd85" FOREIGN KEY ("department_id") REFERENCES "departments"("id") ON DELETE NO ACTION ON UPDATE NO ACTION
        `);
    await queryRunner.query(`
            ALTER TABLE "users"
            ADD CONSTRAINT "FK_9568a0fda18937f1082a82ecbaf" FOREIGN KEY ("designation_id") REFERENCES "designations"("id") ON DELETE NO ACTION ON UPDATE NO ACTION
        `);
    await queryRunner.query(`
            ALTER TABLE "users"
            ADD CONSTRAINT "FK_e1a78b5063cfcb09de0d419225d" FOREIGN KEY ("work_schedule_id") REFERENCES "work_schedules"("id") ON DELETE NO ACTION ON UPDATE NO ACTION
        `);
  }

  public async down(queryRunner: QueryRunner): Promise<void> {
    await queryRunner.query(`
            ALTER TABLE "users" DROP CONSTRAINT "FK_e1a78b5063cfcb09de0d419225d"
        `);
    await queryRunner.query(`
            ALTER TABLE "users" DROP CONSTRAINT "FK_9568a0fda18937f1082a82ecbaf"
        `);
    await queryRunner.query(`
            ALTER TABLE "users" DROP CONSTRAINT "FK_0921d1972cf861d568f5271cd85"
        `);
    await queryRunner.query(`
            ALTER TABLE "designations" DROP CONSTRAINT "FK_97884615dba807341722aa7aa4b"
        `);
    await queryRunner.query(`
            ALTER TABLE "late_applications" DROP CONSTRAINT "FK_fc72b8f9875aaa4c3c4dcc64bec"
        `);
    await queryRunner.query(`
            ALTER TABLE "late_applications" DROP CONSTRAINT "FK_debb568119494dbca325c5a0d9f"
        `);
    await queryRunner.query(`
            ALTER TABLE "app_notifications" DROP CONSTRAINT "FK_d58a17daea94b5f6f18d4ce9cf5"
        `);
    await queryRunner.query(`
            ALTER TABLE "app_notifications" DROP CONSTRAINT "FK_8bcc01715bbea6fed4bc654cb93"
        `);
    await queryRunner.query(`
            ALTER TABLE "daily_attendances" DROP CONSTRAINT "FK_4f46ed7e74cf4467e4aaf069bdd"
        `);
    await queryRunner.query(`
            DROP TABLE "settings"
        `);
    await queryRunner.query(`
            DROP TABLE "holidays"
        `);
    await queryRunner.query(`
            DROP TABLE "users"
        `);
    await queryRunner.query(`
            DROP TABLE "work_schedules"
        `);
    await queryRunner.query(`
            DROP TABLE "departments"
        `);
    await queryRunner.query(`
            DROP TABLE "designations"
        `);
    await queryRunner.query(`
            DROP TABLE "late_applications"
        `);
    await queryRunner.query(`
            DROP TABLE "statuses"
        `);
    await queryRunner.query(`
            DROP TABLE "app_notifications"
        `);
    await queryRunner.query(`
            DROP TABLE "daily_attendances"
        `);
  }
}
