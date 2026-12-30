<x-layout title="Dashboard">
    <div class="stats">
        <x-stat label="Departments" :value="$departmentCount" icon="layers" :href="url('admin/departments')" />
        <x-stat label="Users" :value="$userCount" icon="users" :href="url('admin/users')" />
        <x-stat label="Holidays" :value="$holidayCount" icon="sun" :href="url('admin/holidays')" />
    </div>
    <h2>Recent attendance</h2>
    <x-table :columns="config('modules.admin.attendances.columns')" :rows="$recentAttendances" />
    <h2>Recent users</h2>
    <x-table :columns="config('modules.admin.users.columns')" :rows="$recentUsers" />
</x-layout>
