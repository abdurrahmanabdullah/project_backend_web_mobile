<!DOCTYPE html>
<html lang="{{ str_replace('_', '-', app()->getLocale()) }}" x-data="{ darkMode: localStorage.getItem('darkMode') === 'true' }" x-bind:class="{ 'dark': darkMode }">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="csrf-token" content="{{ csrf_token() }}">
    <title>{{ config('app.name', 'Laravel') }}</title>
    @vite(['resources/css/app.css', 'resources/js/app.js'])
    <script src="https://cdn.ckeditor.com/ckeditor5/36.0.1/classic/ckeditor.js"></script>
    <script defer src="https://unpkg.com/alpinejs@3.x.x/dist/cdn.min.js"></script>
    
    <!-- Dark mode initialization script -->
    <script>
        // Initialize dark mode before Alpine.js loads
        if (localStorage.getItem('darkMode') === null) {
            localStorage.setItem('darkMode', 'false');
        }
    </script>
</head>
  <body class="font-sans antialiased bg-gray-100 dark:bg-gray-900 transition-colors duration-300">
    @php($type = $type ?? 'frontend')
    <div class="min-h-screen">
        @if($type === 'admin')
            @include('admin.navigation')
            @include('admin.sidebar') 
        @elseif($type === 'user')
            @include('user.navigation')
            @include('user.sidebar') 
        @else
            @include('frontend.navigation')
        @endif

        @if (isset($header))
            <header class="bg-white dark:bg-gray-800 shadow transition-colors duration-300">
                <div class="py-6 mx-auto max-w-7xl">
                    {{ $header }}
                </div>
            </header>
        @endif

        @if($type === 'admin' || $type === 'user')
            <main class="min-h-screen pb-16 bg-gray-50 dark:bg-gray-900 lg:ml-64 ml-16 transition-colors duration-300">
                <div class="p-8 space-y-8">
                    {{ $slot }}
                </div>
            </main>
            @if($type === 'admin')
                @include('admin.footer') 
            @else
                @include('user.footer')
            @endif
        @else
            <main class="min-h-screen pb-16 bg-gray-50 dark:bg-gray-900 transition-colors duration-300">
                <div class="p-8 space-y-8">
                    {{ $slot }}
                </div>
            </main>
            @include('frontend.footer')
        @endif
    </div>
    @stack('scripts')
</body>
  </html>