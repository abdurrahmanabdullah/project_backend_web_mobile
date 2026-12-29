import { MigrationInterface, QueryRunner } from "typeorm";

export class Migration1798538016229 implements MigrationInterface {
    name = 'Migration1798538016229'

    public async up(queryRunner: QueryRunner): Promise<void> {
        await queryRunner.query(`CREATE TABLE "targets" ("id" SERIAL NOT NULL, "title" character varying(150) NOT NULL, "description" text, "targetAmount" numeric(12,2) NOT NULL DEFAULT '0', "achievedAmount" numeric(12,2) NOT NULL DEFAULT '0', "startDate" date NOT NULL, "endDate" date NOT NULL, "created_at" TIMESTAMP NOT NULL DEFAULT now(), "updated_at" TIMESTAMP NOT NULL DEFAULT now(), CONSTRAINT "PK_87084f49e9de9dd6a3e83906584" PRIMARY KEY ("id"))`);
    }

    public async down(queryRunner: QueryRunner): Promise<void> {
        await queryRunner.query(`DROP TABLE "targets"`);
    }

}
