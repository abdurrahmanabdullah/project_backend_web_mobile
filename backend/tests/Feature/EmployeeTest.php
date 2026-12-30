<?php

namespace Tests\Feature;

use App\Models\DailyAttendance;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class EmployeeTest extends TestCase
{
    use RefreshDatabase;

    public function test_applying_late_notifies_the_employee_and_the_admins(): void
    {
        $admin = User::factory()->admin()->create();
        $user = User::factory()->create();
        $other = User::factory()->create();

        $this->loginAs($user)->postJson('/api/user/apply-late', ['date' => 'tomorrow'])->assertUnprocessable();
        $this->postJson('/api/user/apply-late', ['date' => '2026-01-15', 'reason' => 'Traffic'])->assertCreated()
            ->assertJsonPath('date', '2026-01-15')->assertJsonPath('status.name', 'Pending');

        $this->getJson('/api/user/late-applications')->assertJsonCount(1)->assertJsonPath('0.reason', 'Traffic');
        $this->getJson('/api/user/notifications')->assertJsonCount(1)
            ->assertJsonPath('0.late_application.date', '2026-01-15')->assertJsonPath('0.is_read', 'false');
        $this->loginAs($admin)->getJson('/api/user/notifications')->assertJsonCount(1);
        $this->getJson('/api/admin/late-applications')->assertJsonPath('0.user.email', $user->email);
        $this->loginAs($other)->getJson('/api/user/late-applications')->assertJsonCount(0);
        $this->getJson('/api/user/notifications')->assertJsonCount(0);
    }

    public function test_the_dashboard_counts_only_your_own_attendance(): void
    {
        [$user, $other] = User::factory(2)->create();
        foreach (range(1, 7) as $day) {
            DailyAttendance::query()->create(['user_id' => $user->id, 'date' => "2026-01-0$day", 'status' => 'present']);
        }
        DailyAttendance::query()->create(['user_id' => $other->id, 'date' => '2026-01-09', 'status' => 'present']);

        $this->loginAs($user)->getJson('/api/user/dashboard')->assertJsonPath('myAttendanceCount', 7)
            ->assertJsonCount(5, 'myRecentAttendances')->assertJsonPath('myRecentAttendances.0.date', '2026-01-07');
        $this->getJson('/api/user/attendances')->assertJsonCount(7);
    }

    public function test_dashboards_count_attendance_and_applications_by_status(): void
    {
        [$user, $other] = User::factory(2)->create();
        foreach (['present', 'Present', 'late', 'absent'] as $day => $status) {
            DailyAttendance::query()->create(['user_id' => $user->id, 'date' => '2026-01-0'.($day + 1), 'status' => $status]);
        }
        $this->loginAs($other)->postJson('/api/user/apply-late', ['date' => '2026-01-14', 'reason' => 'Rain']);
        $this->loginAs($user)->postJson('/api/user/apply-late', ['date' => '2026-01-15', 'reason' => 'Traffic']);

        $attendances = ['total' => 4, 'present' => 2, 'late' => 1, 'absent' => 1];
        $this->getJson('/api/user/dashboard')->assertJsonPath('attendances', $attendances)
            ->assertJsonPath('applications.pending', 1)->assertJsonCount(1, 'recentApplications')
            ->assertJsonPath('recentApplications.0.status.name', 'Pending');
        $this->loginAsAdmin();
        $this->getJson('/api/admin/dashboard')->assertJsonPath('attendances', $attendances)
            ->assertJsonPath('applications', ['total' => 2, 'approved' => 0, 'pending' => 2, 'rejected' => 0, 'cancelled' => 0]);
    }

    public function test_people_edit_their_profile_but_not_their_role(): void
    {
        $other = User::factory()->create();
        $user = User::factory()->create();
        $this->loginAs($user)->postJson('/api/user/profile', ['name' => 'New Name', 'phone' => '0170', 'role' => 'admin'])
            ->assertOk()->assertJsonPath('name', 'New Name')->assertJsonPath('role', 'user');
        $this->assertSame('user', $user->fresh()->role->value);
        $this->postJson('/api/user/profile', ['email' => $other->email])->assertUnprocessable();
        $this->postJson('/api/user/profile', ['email' => $user->email])->assertOk();
    }

    public function test_changing_the_password_needs_the_current_one(): void
    {
        $user = User::factory()->create();
        $new = ['newPassword' => 'secret2', 'confirmPassword' => 'secret2'];
        $this->loginAs($user)->putJson('/api/users/me/password', ['currentPassword' => 'wrong', ...$new])->assertUnprocessable();
        $this->putJson('/api/users/me/password', ['currentPassword' => 'password', ...$new])->assertOk();
        $this->postJson('/api/auth/login', ['email' => $user->email, 'password' => 'secret2'])->assertOk();
    }

    public function test_a_deactivated_account_is_logged_out(): void
    {
        $this->loginAs(User::factory()->create())->putJson('/api/users/deactivate')->assertOk();
        $this->app['auth']->forgetGuards();
        $this->getJson('/api/auth/me')->assertUnauthorized();
    }

    public function test_targets_can_be_added_and_listed(): void
    {
        $this->loginAs(User::factory()->create());
        $target = ['title' => 'Q1', 'targetAmount' => 1000, 'startDate' => '2026-01-01', 'endDate' => '2026-03-31'];
        $this->postJson('/api/targets', [...$target, 'endDate' => '2025-01-01'])->assertUnprocessable();
        $this->postJson('/api/targets', $target)->assertCreated()->assertJsonPath('targetAmount', '1000.00');
        $this->getJson('/api/targets')->assertJsonCount(1)->assertJsonPath('0.achievedAmount', '0.00');
    }
}
