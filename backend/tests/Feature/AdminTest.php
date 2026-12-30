<?php

namespace Tests\Feature;

use App\Models\AppNotification;
use App\Models\DailyAttendance;
use App\Models\Department;
use App\Models\Designation;
use App\Models\Setting;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Route;
use PHPUnit\Framework\Attributes\DataProvider;
use Tests\TestCase;

class AdminTest extends TestCase
{
    use RefreshDatabase;

    public function test_employees_cannot_use_any_admin_route(): void
    {
        $this->loginAs(User::factory()->create());
        $checked = 0;

        foreach (Route::getRoutes() as $route) {
            if (str_starts_with($route->uri(), 'api/admin/') || $route->uri() === 'api/users/{id}') {
                $this->json($route->methods()[0], str_replace('{id}', 'x', $route->uri()))->assertForbidden();
                $checked++;
            }
        }
        $this->assertGreaterThan(40, $checked);
    }

    public static function modules(): array
    {
        return [
            'departments' => ['departments', ['name' => 'Engineering'], ['name' => 'Sales']],
            'holidays' => ['holidays', ['name' => 'New Year', 'date' => '2026-01-01'], ['name' => 'Eid', 'date' => '2026-03-20']],
            'statuses' => ['statuses', ['name' => 'On hold'], ['name' => 'Closed']],
            'work schedules' => [
                'work-schedules',
                ['name' => 'Morning', 'start_time' => '09:00', 'end_time' => '18:00', 'break_duration_minutes' => '60'],
                ['name' => 'Night', 'start_time' => '22:00', 'end_time' => '06:00', 'break_duration_minutes' => '30'],
            ],
        ];
    }

    #[DataProvider('modules')]
    public function test_a_module_can_be_created_listed_edited_and_deleted(string $path, array $first, array $second): void
    {
        $this->loginAsAdmin();
        $this->getJson("/api/admin/$path/create")->assertOk();
        $this->postJson("/api/admin/$path/create", [])->assertUnprocessable();
        $other = $this->postJson("/api/admin/$path/create", $first)->assertCreated()->json('id');
        $id = $this->postJson("/api/admin/$path/create", $first)->assertCreated()->assertJson($first, strict: true)->json('id');

        $this->putJson("/api/admin/$path/edit/$id", $second)->assertOk()->assertJson($second, strict: true);
        $this->getJson("/api/admin/$path/edit/$id")->assertOk()->assertJson(['id' => $id, ...$second], strict: true);
        $this->getJson("/api/admin/$path/edit/$other")->assertJson($first, strict: true);

        $this->getJson("/api/admin/$path?search={$second['name']}")->assertJsonCount(1)
            ->assertHeader('X-Total-Count', '1')->assertJsonPath('0.id', $id);
        $this->deleteJson("/api/admin/$path/$id")->assertOk();
        $this->getJson("/api/admin/$path/edit/$id")->assertNotFound();
        $this->getJson("/api/admin/$path")->assertJsonCount(1);
    }

    public function test_designations_belong_to_a_department(): void
    {
        $this->loginAsAdmin();
        $department = Department::query()->create(['name' => 'Engineering']);
        $this->getJson('/api/admin/designations/create')->assertExactJson([['id' => $department->id, 'name' => 'Engineering']]);
        $this->postJson('/api/admin/designations', ['name' => 'Dev', 'department_id' => fake()->uuid()])->assertUnprocessable();

        $id = $this->postJson('/api/admin/designations', ['name' => 'Dev', 'department_id' => $department->id])
            ->assertCreated()->assertJsonPath('department.name', 'Engineering')->json('id');
        $this->getJson("/api/admin/designations/edit/$id")->assertJsonPath('designation.id', $id)->assertJsonCount(1, 'departments');
        $this->getJson('/api/admin/designations?search=engin')->assertJsonCount(1);

        $this->deleteJson("/api/admin/departments/$department->id")->assertConflict();
        $this->deleteJson("/api/admin/designations/$id")->assertOk();
        $this->deleteJson("/api/admin/departments/$department->id")->assertOk();
    }

    public function test_lists_are_paged_and_search_text_is_taken_literally(): void
    {
        $this->loginAsAdmin();
        foreach (range(1, 25) as $i) {
            Department::query()->create(['name' => "Department $i"]);
        }
        $this->getJson('/api/admin/departments')->assertJsonCount(10)->assertHeader('X-Total-Count', '25');
        $ids = collect([1, 2, 3])->flatMap(fn ($page) => $this->getJson("/api/admin/departments?page=$page&limit=10")->json('*.id'));
        $this->assertCount(25, $ids->unique());
        $this->getJson('/api/admin/departments?search=%25')->assertJsonCount(0);
        $this->getJson('/api/admin/departments?limit=1000')->assertUnprocessable();
    }

    public function test_attendance_and_notifications_can_be_listed_and_deleted(): void
    {
        $user = User::factory()->create(['name' => 'Jane']);
        $attendance = DailyAttendance::query()->create(['user_id' => $user->id, 'date' => '2026-01-15', 'status' => 'present', 'check_in_time' => '09:02']);
        $notification = AppNotification::query()->create(['user_id' => $user->id, 'title' => 'Hi', 'message' => 'Hello', 'type' => 'info']);
        $this->loginAsAdmin();

        $this->getJson('/api/admin/attendances?search=jane')->assertJsonPath('0.date', '2026-01-15')->assertJsonPath('0.user.name', 'Jane');
        $this->getJson('/api/admin/notifications')->assertJsonPath('0.is_read', 'false');
        $this->deleteJson("/api/admin/attendances/$attendance->id")->assertOk();
        $this->deleteJson("/api/admin/notifications/$notification->id")->assertOk();
        $this->getJson('/api/admin/dashboard')->assertJsonPath('userCount', 2)->assertJsonCount(0, 'recentAttendances');
    }

    public function test_settings_are_updated_in_place(): void
    {
        $this->loginAsAdmin();
        $this->getJson('/api/admin/settings')->assertOk();
        $this->postJson('/api/admin/settings', ['site_name' => 'My Company', 'contact_email' => ''])->assertOk();
        $this->getJson('/api/admin/settings')->assertJsonPath('site_name', 'My Company');
        $this->assertSame(1, Setting::query()->count());
    }

    public function test_admins_manage_users_but_cannot_lock_themselves_out(): void
    {
        $admin = User::factory()->admin()->create();
        $user = User::factory()->create();
        $this->loginAs($user)->getJson('/api/auth/me')->assertOk();
        $userToken = $user->tokens()->count();
        $this->assertSame(2, $userToken);

        $this->loginAs($admin);
        $this->getJson('/api/admin/users')->assertJsonCount(2)->assertJsonMissingPath('0.password');
        $this->putJson("/api/users/$user->id", ['role' => 'admin'])->assertOk()->assertJsonPath('role', 'admin');
        $this->putJson("/api/users/$user->id", ['is_active' => false])->assertOk()->assertJsonPath('role', 'admin');
        $this->assertSame(0, $user->tokens()->count());

        $this->putJson("/api/users/$admin->id", ['role' => 'user'])->assertConflict();
        $this->deleteJson("/api/admin/users/$admin->id")->assertConflict();
        $this->deleteJson("/api/admin/users/$user->id")->assertOk();
        $this->getJson('/api/admin/users')->assertJsonCount(1);
    }

    public function test_a_designation_in_use_is_kept(): void
    {
        $this->loginAsAdmin();
        $department = Department::query()->create(['name' => 'A']);
        $designation = Designation::query()->create(['name' => 'B', 'department_id' => $department->id]);
        User::factory()->create(['designation_id' => $designation->id]);
        $this->deleteJson("/api/admin/designations/$designation->id")->assertConflict();
    }
}
