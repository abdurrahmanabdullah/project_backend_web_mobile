import { MigrationInterface, QueryRunner } from 'typeorm';

export class CreateWorkSchedules1750782563134 implements MigrationInterface {
  name = 'CreateWorkSchedules1750782563134';

  public async up(queryRunner: QueryRunner): Promise<void> {
    await queryRunner.query(`CREATE TABLE "work_schedules" (
            "id" uuid NOT NULL, "name" character varying NOT NULL, "start_time" character varying NOT NULL, "end_time" character varying NOT NULL, "break_duration_minutes" character varying NOT NULL, "created_at" TIMESTAMP NULL, "updated_at" TIMESTAMP NULL, "deleted_at" TIMESTAMP NULL,
            "created_at" TIMESTAMP NOT NULL DEFAULT now(),
            "updated_at" TIMESTAMP NOT NULL DEFAULT now(),
            "deleted_at" TIMESTAMP
          )`);
  }

  public async down(queryRunner: QueryRunner): Promise<void> {
    await queryRunner.query(`DROP TABLE "work_schedules"`);
  }
}
