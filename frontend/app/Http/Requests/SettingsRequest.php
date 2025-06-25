<?php

namespace App\Requests;

class SettingsRequest
{
    public string $site_name;
    public string $site_description;
    public string $site_logo;
    public string $site_favicon;
    public string $contact_email;
    public string $contact_phone;

    public function __construct(string $site_name, string $site_description, string $site_logo, string $site_favicon, string $contact_email, string $contact_phone) {
        $this->site_name = $site_name;
        $this->site_description = $site_description;
        $this->site_logo = $site_logo;
        $this->site_favicon = $site_favicon;
        $this->contact_email = $contact_email;
        $this->contact_phone = $contact_phone;
    }
}
