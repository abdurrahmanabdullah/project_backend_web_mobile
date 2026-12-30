<x-guest :title="$status === 404 ? 'Not found' : 'Something went wrong'">
    <p>{{ $message }}</p>
    <p><a href="{{ route('home') }}">Go to the dashboard</a></p>
</x-guest>
