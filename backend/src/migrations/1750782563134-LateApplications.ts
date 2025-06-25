import { MigrationInterface, QueryRunner } from 'typeorm';

export class CreateLateApplications1750782563134 implements MigrationInterface {
  name = 'CreateLateApplications1750782563134';

  public async up(queryRunner: QueryRunner): Promise<void> {
    await queryRunner.query(`CREATE TABLE "late_applications" (
            "id" uuid NOT NULL, "user_id" uuid NOT NULL, "date" character varying NOT NULL, "reason" text NOT NULL, "status_id" uuid NOT NULL, "created_at" TIMESTAMP NULL, "updated_at" TIMESTAMP NULL, "deleted_at" TIMESTAMP NULL,
            "created_at" TIMESTAMP NOT NULL DEFAULT now(),
            "updated_at" TIMESTAMP NOT NULL DEFAULT now(),
            "deleted_at" TIMESTAMP
          )`);
  }

  public async down(queryRunner: QueryRunner): Promise<void> {
    await queryRunner.query(`DROP TABLE "late_applications"`);
  }
}
