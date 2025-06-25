// src/user/interfaces/user.interface.ts
export interface User {
  id: string;
  name: string;
  first_name?: string;
  last_name?: string;
  username: string;
  email: string;
  password?: string;
  role: string;
  image?: string;
  email_verified: boolean;
  email_verified_at?: Date;
  email_verification_token?: string;
  reset_password_token?: string;
  refresh_token?: string;
  countryCode?: string;
  language?: string;
  timezone?: string;
  created_at: Date;
  updated_at: Date;
  deletedAt?: Date;
}
