// src/mail/mail.service.ts
import { Injectable, Logger } from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import * as nodemailer from 'nodemailer';

@Injectable()
export class MailService {
  private readonly logger = new Logger(MailService.name);
  private defaultTransporter: nodemailer.Transporter;

  constructor(private configService: ConfigService) {
    // Initialize default transporter for system emails
    this.defaultTransporter = nodemailer.createTransport({
      host: this.configService.get('MAIL_HOST'),
      port: this.configService.get('MAIL_PORT'),
      secure: this.configService.get('MAIL_ENCRYPTION') === 'true',
      auth: {
        user: this.configService.get('MAIL_USERNAME'),
        pass: this.configService.get('MAIL_PASSWORD'),
      },
    });
  }

  private getEmailTemplate(type: 'verification' | 'reset', data: any) {
    const baseTemplate = `
      <!DOCTYPE html>
      <html>
      <head>
        <style>
          body {
            font-family: Arial, sans-serif;
            line-height: 1.6;
            margin: 0;
            padding: 0;
            background: linear-gradient(to right, #2C2B58, #13132F);
          }
          .container {
            max-width: 600px;
            margin: 20px auto;
            padding: 20px;
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
          }
          .header {
            text-align: center;
            padding: 20px;
            background: linear-gradient(to right, rgba(0, 196, 255, 0.4), rgba(0, 255, 200, 0.3));
            border-radius: 8px 8px 0 0;
          }
          .logo {
            width: 150px;
            margin-bottom: 20px;
          }
          .button {
            display: inline-block;
            padding: 12px 24px;
            background: linear-gradient(to right, #6366f1, #a855f7);
            color: white;
            text-decoration: none;
            border-radius: 25px;
            margin: 20px 0;
          }
          .footer {
            text-align: center;
            margin-top: 20px;
            padding: 20px;
            color: #666;
            font-size: 12px;
          }
          .social-links {
            margin: 20px 0;
          }
          .social-links a {
            margin: 0 10px;
            color: #666;
            text-decoration: none;
          }
        </style>
      </head>
      <body>
        <div class="container">
          <div class="header">
            <img src="${this.configService.get('APP_URL')}/images/logo.png" alt="App@Once" class="logo">
          </div>
          ${type === 'verification' ? this.getVerificationContent(data) : this.getResetContent(data)}
          <div class="footer">
            <div class="social-links">
              <a href="https://twitter.com/appatonce">Twitter</a> | 
              <a href="https://facebook.com/appatonce">Facebook</a>
            </div>
            <p>© ${new Date().getFullYear()} App@Once. All rights reserved.</p>
            <p>If you did not create this account, please ignore this email.</p>
            <p><a href="${this.configService.get('APP_URL')}/unsubscribe">Unsubscribe</a></p>
          </div>
        </div>
      </body>
      </html>
    `;

    return baseTemplate;
  }

  private getVerificationContent(data: { url: string }) {
    return `
      <div style="padding: 20px; text-align: center;">
        <h1>Welcome to App@Once</h1>
        <p>Please click the button below to confirm your email address and activate your account.</p>
        <a href="${data.url}" class="button">Confirm Email</a>
      </div>
    `;
  }

  private getResetContent(data: { url: string }) {
    return `
      <div style="padding: 20px; text-align: center;">
        <h1>Reset Your Password</h1>
        <p>Click the button below to reset your password. This link will expire in 1 hour.</p>
        <a href="${data.url}" class="button">Reset Password</a>
      </div>
    `;
  }

  async sendVerificationEmail(
    email: string,
    token: string,
    userId: string,
  ): Promise<void> {
    const verificationUrl = `${this.configService.get(
      'FRONTEND_URL',
    )}/verify-email?token=${token}&id=${userId}`;

    const msg = {
      to: email,
      from: this.configService.get('MAIL_FROM_ADDRESS'),
      subject: 'Verify your App@Once email address',
      html: this.getEmailTemplate('verification', { url: verificationUrl }),
    };

    try {
      await this.defaultTransporter.sendMail(msg);
    } catch (error) {
      this.logger.error('Email Error:', error);
      throw error;
    }
  }

  async sendPasswordResetEmail(email: string, token: string): Promise<void> {
    const resetUrl = `${this.configService.get(
      'FRONTEND_URL',
    )}/reset-password?token=${token}`;

    const msg = {
      to: email,
      from: this.configService.get('MAIL_FROM_ADDRESS'),
      subject: 'Reset your App@Once password',
      html: this.getEmailTemplate('reset', { url: resetUrl }),
    };

    try {
      await this.defaultTransporter.sendMail(msg);
    } catch (error) {
      this.logger.error('Email Error:', error);
      throw error;
    }
  }
}
