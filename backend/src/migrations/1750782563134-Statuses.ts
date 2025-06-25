import { MigrationInterface, QueryRunner } from 'typeorm';

export class CreateStatuses1750782563134 implements MigrationInterface {
  name = 'CreateStatuses1750782563134';

  public async up(queryRunner: QueryRunner): Promise<void> {
    await queryRunner.query(`CREATE TABLE "statuses" (
            "id" uuid NOT NULL, "name" character varying NOT NULL, "created_at" TIMESTAMP NULL, "updated_at" TIMESTAMP NULL,
            "created_at" TIMESTAMP NOT NULL DEFAULT now(),
            "updated_at" TIMESTAMP NOT NULL DEFAULT now(),
            "deleted_at" TIMESTAMP
          )`);
  }

  public async down(queryRunner: QueryRunner): Promise<void> {
    await queryRunner.query(`DROP TABLE "statuses"`);
  }
}
