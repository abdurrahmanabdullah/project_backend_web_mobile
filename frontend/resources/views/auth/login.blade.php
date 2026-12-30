<x-guest title="Log in">
    <form method="post">
        @csrf
        <x-field name="email" label="Email" type="email" autocomplete="email" autofocus />
        <x-field name="password" label="Password" type="password" autocomplete="current-password" />
        <button class="button">Log in</button>
    </form>
    <p><a href="{{ route('password.request') }}">Forgot your password?</a></p>
    <p>No account? <a href="{{ route('register') }}">Register</a></p>
</x-guest>
