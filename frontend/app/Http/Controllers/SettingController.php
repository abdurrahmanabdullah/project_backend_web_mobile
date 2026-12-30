<?php

namespace App\Http\Controllers;

use Illuminate\Contracts\View\View;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;

class SettingController extends Controller
{
    private const FIELDS = [
        ['name' => 'site_name', 'label' => 'Site name'],
        ['name' => 'site_description', 'label' => 'Site description', 'type' => 'textarea', 'optional' => true],
        ['name' => 'site_logo', 'label' => 'Logo link', 'optional' => true],
        ['name' => 'site_favicon', 'label' => 'Favicon link', 'optional' => true],
        ['name' => 'contact_email', 'label' => 'Contact email', 'type' => 'email', 'optional' => true],
        ['name' => 'contact_phone', 'label' => 'Contact phone', 'optional' => true],
    ];

    public function show(): View
    {
        return view('settings', ['settings' => $this->api->get('admin/settings'), 'fields' => self::FIELDS]);
    }

    public function update(Request $request): RedirectResponse
    {
        $this->api->post('admin/settings', $request->only(array_column(self::FIELDS, 'name')));

        return back()->with('success', 'Settings saved.');
    }
}
