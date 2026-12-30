<x-guest title="Register">
    <form method="post">
        @csrf
        <x-field name="name" label="Name" minlength="2" autocomplete="name" autofocus />
        <x-field name="email" label="Email" type="email" autocomplete="email" />
        <x-field name="password" label="Password" type="password" minlength="6" autocomplete="new-password" />
        <x-field name="password_confirmation" label="Confirm password" type="password" autocomplete="new-password" />
        <button class="button">Register</button>
    </form>
    <p>Already registered? <a href="{{ route('login') }}">Log in</a></p>
</x-guest>
