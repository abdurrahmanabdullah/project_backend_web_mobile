<x-guest title="Reset password">
    <form method="post">
        @csrf
        <input type="hidden" name="token" value="{{ request()->query('token') }}">
        <x-field name="email" label="Email" type="email" :value="request()->query('email')" autocomplete="email" />
        <x-field name="password" label="New password" type="password" minlength="6" autocomplete="new-password" />
        <x-field name="password_confirmation" label="Confirm password" type="password" autocomplete="new-password" />
        <button class="button">Reset password</button>
    </form>
</x-guest>
