{{-- The page frame after logging in: side menu, top bar, messages. $user comes from AppServiceProvider. --}}
@props(['title'])
<!DOCTYPE html>
<html lang="en">
<head><x-head :title="$title" /></head>
<body>
    <aside class="sidebar">
        <a class="brand" href="{{ route('home') }}">{{ config('app.name') }}</a>
        <nav aria-label="Main">
            @foreach (config('menu')[$user->area()] as $path => [$label, $icon])
                <a href="{{ url($path) }}" title="{{ $label }}" @if (request()->is($path, "$path/*")) aria-current="page" @endif>
                    <x-icon :name="$icon" /><span>{{ $label }}</span>
                </a>
            @endforeach
        </nav>
    </aside>
    <div class="content">
        <header class="topbar">
            <a href="{{ route('home') }}"><img src="{{ asset('logo.png') }}" alt="Dashboard" width="32" height="32"></a>
            <div class="row">
                <button type="button" class="icon-button" data-theme-toggle aria-label="Switch between light and dark"><x-icon name="moon" /></button>
                <a class="row" href="{{ route('profile') }}">
                    <x-avatar :src="$user->get('image')" :name="$user->get('name')" />
                    <span class="wide-only">{{ $user->get('name') }}</span>
                </a>
                <form method="post" action="{{ route('logout') }}">
                    @csrf
                    <button class="icon-button" aria-label="Log out" title="Log out"><x-icon name="logout" /></button>
                </form>
            </div>
        </header>
        <main>
            <div class="page-header">
                <h1>{{ $title }}</h1>
                {{ $actions ?? '' }}
            </div>
            <x-messages />
            {{ $slot }}
        </main>
    </div>
</body>
</html>
