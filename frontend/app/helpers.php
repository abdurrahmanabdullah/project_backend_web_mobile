<?php

if (!function_exists('language_direction')) {
    function language_direction($language = null)
    {
        $language = $language ?? app()->getLocale();
        $language = strtolower(substr($language, 0, 2));
        $rtlLanguages = [
            'ar', 'arc', 'bcc', 'bqi', 'ckb', 'dv', 'fa', 'glk', 'he', 'lrc', 'mzn', 'pnb', 'ps', 'sd', 'ug', 'ur', 'yi',
        ];

        return in_array($language, $rtlLanguages) ? 'rtl' : 'ltr';
    }
}

if (!function_exists('getRoleForTemplate')) {
    function getRoleForTemplate()
    {
        $user = auth()->user();
        $roleForTemplate = 'guest';  // Default for non-logged-in users

        if ($user) {
            switch ($user->role) {
                case 'super_admin':
                case 'admin':
                    $roleForTemplate = 'admin';
                    break;
                case 'vendor':
                    $roleForTemplate = 'vendor';
                    break;
                case 'user':
                    $roleForTemplate = 'customer';
                    break;
                case 'deliveryman':
                    $roleForTemplate = 'deliveryman';
                    break;
            }
        }

        return $roleForTemplate;
    }
}

if (!function_exists('getExtensionFromMimeType')) {
    function getExtensionFromMimeType($mimeType)
    {
        switch ($mimeType) {
            case 'image/jpeg':
                return 'jpg';
            case 'image/png':
                return 'png';
            case 'image/gif':
                return 'gif';
            default:
                throw new \Exception("Unsupported image type: {$mimeType}");
        }
    }
}
