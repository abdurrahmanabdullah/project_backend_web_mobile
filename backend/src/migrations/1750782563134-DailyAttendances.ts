import { MigrationInterface, QueryRunner } from 'typeorm';

export class CreateDailyAttendances1750782563134 implements MigrationInterface {
  name = 'CreateDailyAttendances1750782563134';

  public async up(queryRunner: QueryRunner): Promise<void> {
    await queryRunner.query(`CREATE TABLE "daily_attendances" (
            "id" uuid NOT NULL, "user_id" uuid NOT NULL, "date" character varying NOT NULL, "status" character varying NOT NULL, "check_in_time" character varying NULL, "check_out_time" character varying NULL, "created_at" TIMESTAMP NULL, "updated_at" TIMESTAMP NULL, "deleted_at" TIMESTAMP NULL,
            "created_at" TIMESTAMP NOT NULL DEFAULT now(),
            "updated_at" TIMESTAMP NOT NULL DEFAULT now(),
            "deleted_at" TIMESTAMP
          )`);
  }

  public async down(queryRunner: QueryRunner): Promise<void> {
    await queryRunner.query(`DROP TABLE "daily_attendances"`);
  }
}
