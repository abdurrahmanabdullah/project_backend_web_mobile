<x-guest title="Forgot password">
    <form method="post">
        @csrf
        <x-field name="email" label="Email" type="email" autocomplete="email" autofocus />
        <button class="button">Send reset link</button>
    </form>
    <p><a href="{{ route('login') }}">Back to log in</a></p>
</x-guest>
