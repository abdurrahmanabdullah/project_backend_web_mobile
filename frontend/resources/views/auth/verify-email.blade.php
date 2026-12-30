<x-guest title="Verify email">
    {{-- A button, because mail scanners open links by themselves --}}
    <form method="post">
        @csrf
        <input type="hidden" name="token" value="{{ request()->query('token') }}">
        <input type="hidden" name="id" value="{{ request()->query('id') }}">
        <button class="button">Confirm my email</button>
    </form>
    <p><a href="{{ route('login') }}">Back to log in</a></p>
</x-guest>
