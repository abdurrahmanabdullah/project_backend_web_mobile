<x-layout title="Dashboard">
    <x-slot:actions><a class="button" href="{{ route('apply-late') }}">Apply late</a></x-slot:actions>
    <div class="stats">
        <x-stat label="Days attended" :value="$myAttendanceCount" icon="calendar" :href="url('user/attendances')" />
    </div>
    <h2>Recent attendance</h2>
    <x-table :columns="config('modules.user.attendances.columns')" :rows="$myRecentAttendances" />
</x-layout>
