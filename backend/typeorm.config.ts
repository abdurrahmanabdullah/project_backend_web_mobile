import { config } from 'dotenv';
import * as path from 'path';
import { DataSource } from 'typeorm';

config();

const dataSource = new DataSource({
  type: 'postgres',
  host: process.env.DB_HOST,
  port: parseInt(process.env.DB_PORT),
  username: process.env.DB_USERNAME,
  password: process.env.DB_PASSWORD,
  database: process.env.DB_DATABASE,
  entities: [path.join(__dirname, 'src/entities/**/*.entity{.ts,.js}')],
  migrations: [path.join(__dirname, 'src/migrations/**/*.ts')],
  synchronize: false,
  logging: ['error', 'migration'],
});

export default dataSource;
