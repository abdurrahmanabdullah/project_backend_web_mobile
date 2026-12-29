import { MigrationInterface, QueryRunner } from 'typeorm';

export class MakeUserPhoneOptional1798538100000 implements MigrationInterface {
  name = 'MakeUserPhoneOptional1798538100000';

  public async up(queryRunner: QueryRunner): Promise<void> {
    await queryRunner.query(
      `ALTER TABLE "users" ALTER COLUMN "phone" DROP NOT NULL`,
    );
  }

  // Fails if any user has no phone number.
  public async down(queryRunner: QueryRunner): Promise<void> {
    await queryRunner.query(
      `ALTER TABLE "users" ALTER COLUMN "phone" SET NOT NULL`,
    );
  }
}
