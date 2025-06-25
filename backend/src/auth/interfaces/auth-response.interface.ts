// src/auth/interfaces/auth-response.interface.ts

export interface UserResponse {
  id: string;
  email: string;
  name: string;
  role: string;
  username: string;
  first_name: string;
  last_name: string;
  image?: string; // Optional
}

export interface AuthResponse {
  user: UserResponse;
  tokens: {
    accessToken: string;
    refresh_token: string;
  };
}
