<?php

namespace Tests\Feature;

use Illuminate\Http\Client\ConnectionException;
use Illuminate\Http\Client\Request;
use Illuminate\Support\Facades\Http;
use Tests\TestCase;

class WebsiteTest extends TestCase
{
    private const ID = '3f2b8c1e-5d4a-4b6f-9a7e-1c2d3e4f5a6b';

    public function test_visitors_must_log_in(): void
    {
        $this->get('/')->assertRedirect('/login');
        $this->get('/admin/departments')->assertRedirect('/login');
        $this->get('/login')->assertOk();
    }

    public function test_logging_in_opens_the_dashboard_of_the_role(): void
    {
        Http::fake(['*/auth/login' => Http::response([
            'user' => ['id' => '1', 'name' => 'Jane', 'role' => 'admin', 'image' => null],
            'tokens' => ['accessToken' => 'a', 'refresh_token' => 'r'],
        ])]);
        $this->post('/login', ['email' => 'a@example.com', 'password' => 'secret'])->assertRedirect('/');
        $this->get('/')->assertRedirect('/admin/dashboard');
        $this->get('/user/dashboard')->assertRedirect('/');
    }

    public function test_a_refused_login_keeps_the_email_but_not_the_password(): void
    {
        Http::fake(['*/auth/login' => Http::response(['message' => 'Invalid email or password'], 401)]);
        $this->from('/login')->post('/login', ['email' => 'a@example.com', 'password' => 'secret'])
            ->assertRedirect('/login')->assertSessionHas('error', 'Invalid email or password')
            ->assertSessionHas('_old_input.email', 'a@example.com')->assertSessionMissing('_old_input.password');
    }

    public function test_every_list_shows_its_rows(): void
    {
        $row = ['id' => self::ID, 'name' => '<b>Row</b>', 'title' => '<b>Row</b>', 'date' => '2026-01-15', 'user' => ['name' => '<b>Row</b>'], 'reason' => '<b>Row</b>'];
        Http::fake(['*' => Http::response([$row], 200, ['X-Total-Count' => '25'])]);

        foreach (config('modules') as $area => $modules) {
            foreach (array_keys($modules) as $module) {
                $this->loginAs($area)->get("/$area/$module?page=2&search=x")->assertOk()->assertSee('of 25')
                    ->assertDontSee('<b>Row</b>', false);
                Http::assertSent(fn (Request $r) => $r->hasHeader('Authorization', 'Bearer access')
                    && str_ends_with($r->url(), "/$area/$module?page=2&limit=10&search=x"));
            }
        }
    }

    public function test_forms_send_only_their_own_fields(): void
    {
        Http::fake(['*' => Http::response(['id' => self::ID, 'name' => 'Old'])]);
        $this->loginAs('admin')->get('/admin/departments/create')->assertOk();
        $this->get('/admin/departments/'.self::ID.'/edit')->assertOk()->assertSee('value="Old"', false);
        $this->put('/admin/departments/'.self::ID, ['name' => 'New', 'role' => 'admin'])->assertRedirect('/admin/departments');
        Http::assertSent(fn (Request $r) => $r->method() === 'PUT' && $r->data() === ['name' => 'New']);
        $this->get('/admin/users/create')->assertNotFound();
        $this->loginAs('user')->delete('/user/attendances/'.self::ID)->assertNotFound();
    }

    public function test_api_errors_are_shown_next_to_the_field(): void
    {
        Http::fake(['*' => Http::response(['message' => 'x', 'errors' => ['name' => ['The name is required.']]], 422)]);
        $this->loginAs('admin')->from('/admin/departments/create')->post('/admin/departments', ['name' => ''])
            ->assertRedirect('/admin/departments/create')->assertSessionHasErrors(['name' => 'The name is required.']);
    }

    public function test_an_expired_token_is_renewed_once(): void
    {
        Http::fake([
            '*/auth/refresh-token' => Http::response(['accessToken' => 'new', 'refresh_token' => 'new-refresh']),
            '*' => fn (Request $r) => $r->hasHeader('Authorization', 'Bearer new') ? Http::response([]) : Http::response(['message' => 'no'], 401),
        ]);
        $this->loginAs('admin')->get('/admin/holidays')->assertOk()->assertSessionHas('tokens.refresh_token', 'new-refresh');
    }

    public function test_an_ended_login_goes_back_to_the_login_page(): void
    {
        Http::fake(['*' => Http::response(['message' => 'Unauthenticated.'], 401)]);
        $this->loginAs('admin')->get('/admin/holidays')->assertRedirect('/login')->assertSessionMissing('tokens');
    }

    public function test_a_stopped_backend_gives_a_clear_page(): void
    {
        Http::fake(fn () => throw new ConnectionException('refused'));
        $this->loginAs('admin')->get('/admin/dashboard')->assertStatus(503)->assertSee('cannot be reached');
        $this->post('/logout')->assertRedirect('/login')->assertSessionMissing('tokens');
    }
}
