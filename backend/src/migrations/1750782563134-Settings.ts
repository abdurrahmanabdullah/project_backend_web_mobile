import { MigrationInterface, QueryRunner } from 'typeorm';

export class CreateSettings1750782563134 implements MigrationInterface {
  name = 'CreateSettings1750782563134';

  public async up(queryRunner: QueryRunner): Promise<void> {
    await queryRunner.query(`CREATE TABLE "settings" (
            "id" uuid NOT NULL, "site_name" character varying NOT NULL, "site_description" text NULL, "site_logo" character varying NULL, "site_favicon" character varying NULL, "contact_email" character varying NULL, "contact_phone" character varying NULL, "created_at" TIMESTAMP NULL, "updated_at" TIMESTAMP NULL,
            "created_at" TIMESTAMP NOT NULL DEFAULT now(),
            "updated_at" TIMESTAMP NOT NULL DEFAULT now(),
            "deleted_at" TIMESTAMP
          )`);
  }

  public async down(queryRunner: QueryRunner): Promise<void> {
    await queryRunner.query(`DROP TABLE "settings"`);
  }
}
