<x-layout :title="$config['title']">
    @isset($config['fields'])
        <x-slot:actions>
            <a class="button" href="{{ route("$route.create", $module) }}">Add {{ $config['singular'] }}</a>
        </x-slot:actions>
    @endisset

    <form class="row" role="search">
        <input type="search" name="search" value="{{ $search }}" aria-label="Search" placeholder="Search..." maxlength="100">
        <button class="button secondary">Search</button>
        @if ($search !== '')
            <a href="{{ route("$route.index", $module) }}">Clear</a>
        @endif
    </form>

    @php
        $hasActions = isset($config['fields']) || ($config['delete'] ?? false);
    @endphp
    <x-table :columns="$config['columns']" :rows="$rows" :empty="$search === '' ? 'Nothing here yet.' : 'No matches.'"
        :actions="$hasActions ? 'modules.actions' : null" :data="compact('module', 'config', 'route')" />
    @if ($rows->hasPages())
        {{ $rows->links() }}
    @endif
</x-layout>
