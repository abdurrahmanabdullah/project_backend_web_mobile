{{-- The page frame before logging in --}}
@props(['title'])
<!DOCTYPE html>
<html lang="en">
<head><x-head :title="$title" /></head>
<body class="guest">
    <main class="card">
        <img src="{{ asset('logo.png') }}" alt="" width="48" height="48">
        <h1>{{ $title }}</h1>
        <x-messages />
        {{ $slot }}
    </main>
</body>
</html>
