<?php

namespace App\Notifications;

use Illuminate\Notifications\Messages\MailMessage;
use Illuminate\Notifications\Notification;

class VerifyEmailAddress extends Notification
{
    public function __construct(private readonly string $token) {}

    public function via(object $notifiable): array
    {
        return ['mail'];
    }

    public function toMail(object $notifiable): MailMessage
    {
        $query = http_build_query(['token' => $this->token, 'id' => $notifiable->id]);

        return (new MailMessage)
            ->subject('Verify your email address')
            ->line('Please confirm your email address to activate your account.')
            ->action('Confirm email', config('app.frontend_url')."/verify-email?$query")
            ->line('If you did not create an account, you can ignore this email.');
    }
}
