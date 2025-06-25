
     <nav class="bg-white dark:bg-gray-800 border-b border-gray-300 dark:border-gray-700 shadow-lg transition-colors duration-300">
      <div class="px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between h-16">
          <div class="flex items-center">
            <a href="{{ route('admin.dashboard') }}" class="flex-shrink-0 flex items-center">
              <img class="h-8 w-auto" src="{{ asset('logo.png') }}" alt="{{ config('app.name') }}">
            </a>
             <div class="ml-6 flex space-x-8">
              
        <a href="{{ url('/admin/dashboard') }}" class="relative text-gray-600 dark:text-gray-400 hover:text-gray-900 dark:hover:text-gray-100 px-3 py-2 text-sm font-medium transition-colors duration-200">
          <x-feathericon-grid class="h-5 w-5 mr-2" />
          <span>{{ __('messages.dashboard') }}</span>
        </a>
      
            </div>
          </div>
     
          <div class="flex items-center space-x-4">
            
    <!-- Dark Mode Toggle -->
    <div class="flex items-center">
      <button 
        @click="darkMode = !darkMode; localStorage.setItem('darkMode', darkMode)"
        class="p-2 rounded-lg bg-gray-200 dark:bg-gray-700 text-gray-600 dark:text-gray-300 hover:bg-gray-300 dark:hover:bg-gray-600 transition-all duration-200"
        :aria-label="darkMode ? 'Switch to light mode' : 'Switch to dark mode'"
        title="Toggle dark mode"
      >
        <!-- Sun icon (visible in dark mode) -->
        <svg x-show="darkMode" class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" 
            d="M12 3v1m0 16v1m9-9h-1M4 12H3m15.364 6.364l-.707-.707M6.343 6.343l-.707-.707m12.728 0l-.707.707M6.343 17.657l-.707.707M16 12a4 4 0 11-8 0 4 4 0 018 0z">
          </path>
        </svg>
        <!-- Moon icon (visible in light mode) -->
        <svg x-show="!darkMode" class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" 
            d="M20.354 15.354A9 9 0 018.646 3.646 9.003 9.003 0 0012 21a9.003 9.003 0 008.354-5.646z">
          </path>
        </svg>
      </button>
    </div>
            
            <div class="relative group">
                <button class="flex items-center focus:outline-none">
                    <img src="{{ Auth::user()->image ?? '/default-avatar.png' }}" alt="User Avatar" class="w-8 h-8 mr-2 rounded-full border-2 border-gray-200 dark:border-gray-600">
                    <span class="hidden md:block text-gray-700 dark:text-gray-300">{{ Auth::user()->name }}</span>
                </button>
    
                <div class="absolute right-0 z-10 hidden w-[250px] py-2 mt-2 bg-white dark:bg-gray-800 border border-gray-200 dark:border-gray-700 rounded-lg shadow-md group-focus-within:block group-hover:block transition-colors duration-200">
                    <div class="flex items-center px-4 py-2">
                        <img src="{{ Auth::user()->image ?? '/default-avatar.png' }}" alt="User Avatar" class="w-10 h-10 mr-3 rounded-full border border-gray-200 dark:border-gray-600">
                        <div>
                            <span class="block font-medium text-gray-800 dark:text-gray-200">{{ Auth::user()->name }}</span>
                            <span class="block text-sm text-gray-500 dark:text-gray-400">{{ Auth::user()->email }}</span>
                        </div>
                    </div>
                    <hr class="my-2 border-gray-300 dark:border-gray-600" />
                    
                    <a href="/admin/profile" class="block w-full px-4 py-2 text-sm text-left text-gray-700 dark:text-gray-300 hover:bg-gray-100 dark:hover:bg-gray-700 transition-colors duration-200">
                      <x-feathericon-user class="inline w-5 h-5 mr-2" />
                      {{ __('messages.profile') }}
                    </a>
                    
                    <form method="POST" action="{{ route('logout') }}">
                        @csrf
                        <button type="submit" class="block w-full px-4 py-2 text-sm text-left text-gray-700 dark:text-gray-300 hover:bg-gray-100 dark:hover:bg-gray-700 transition-colors duration-200">
                            <x-feathericon-log-out class="inline w-5 h-5 mr-2" />
                            {{ __('messages.logout') }}
                        </button>
                    </form>
                </div>
            </div>
          </div>
        </div>
      </div>
    </nav>