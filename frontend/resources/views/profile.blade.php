<x-layout title="Profile">
    <form class="card form" method="post" action="{{ route('profile') }}">
        @csrf
        @method('put')
        <h2>Your details</h2>
        <x-field name="name" label="Name" :value="$profile['name']" autocomplete="name" />
        <x-field name="email" label="Email" type="email" :value="$profile['email']" autocomplete="email" />
        <x-field name="phone" label="Phone" :value="$profile['phone']" optional autocomplete="tel" />
        <x-field name="image" label="Picture link" type="url" :value="$profile['image']" optional />
        <div><button class="button">Save</button></div>
    </form>
    <form class="card form" method="post" action="{{ route('profile.password') }}">
        @csrf
        @method('put')
        <h2>Change password</h2>
        <x-field name="currentPassword" label="Current password" type="password" autocomplete="current-password" />
        <x-field name="newPassword" label="New password" type="password" minlength="6" autocomplete="new-password" />
        <x-field name="confirmPassword" label="Confirm new password" type="password" autocomplete="new-password" />
        <div><button class="button">Change password</button></div>
    </form>
</x-layout>
