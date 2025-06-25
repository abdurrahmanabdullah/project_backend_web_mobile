
    <aside class="fixed top-0 left-0 flex flex-col w-16 h-screen py-4 space-y-2 transition-all duration-300 bg-gray-800 dark:bg-gray-900 lg:w-64 overflow-y-auto">
      <div class="h-full flex flex-col">
        
      <div class="flex items-center justify-center px-4 py-6 lg:justify-start">
        <a href="{{ route('user.dashboard') }}" class="hidden text-xl font-bold text-white lg:block">
          {{ config('app.name') }} User
        </a>
      </div>
        <nav class="flex-1 px-2 py-4 space-y-1">
          
        <a href="{{ url('/user/dashboard') }}"
          class="flex items-center w-full px-3 py-2 text-sm font-medium rounded-md transition-colors duration-200 {{ request()->routeIs('/user/dashboard.*') ? 'bg-gray-900 dark:bg-gray-700 !text-white' : 'text-gray-300 dark:text-gray-400 hover:bg-gray-700 dark:hover:bg-gray-600 hover:text-white' }}">
          <x-feathericon-grid class="h-5 w-5 mr-2" />
          {{ __('messages.dashboard') }}
        </a>

        <a href="{{ url('/user/notifications') }}"
          class="flex items-center w-full px-3 py-2 text-sm font-medium rounded-md transition-colors duration-200 {{ request()->routeIs('/user/notifications.*') ? 'bg-gray-900 dark:bg-gray-700 !text-white' : 'text-gray-300 dark:text-gray-400 hover:bg-gray-700 dark:hover:bg-gray-600 hover:text-white' }}">
          <x-feathericon-bell class="h-5 w-5 mr-2" />
          {{ __('messages.notification') }}
        </a>

        <a href="{{ url('/user/attendances') }}"
          class="flex items-center w-full px-3 py-2 text-sm font-medium rounded-md transition-colors duration-200 {{ request()->routeIs('/user/attendances.*') ? 'bg-gray-900 dark:bg-gray-700 !text-white' : 'text-gray-300 dark:text-gray-400 hover:bg-gray-700 dark:hover:bg-gray-600 hover:text-white' }}">
          <x-feathericon-layers class="h-5 w-5 mr-2" />
          {{ __('messages.my_attendances') }}
        </a>

        <a href="{{ url('/user/late-applications') }}"
          class="flex items-center w-full px-3 py-2 text-sm font-medium rounded-md transition-colors duration-200 {{ request()->routeIs('/user/late-applications.*') ? 'bg-gray-900 dark:bg-gray-700 !text-white' : 'text-gray-300 dark:text-gray-400 hover:bg-gray-700 dark:hover:bg-gray-600 hover:text-white' }}">
          <x-feathericon-tag class="h-5 w-5 mr-2" />
          {{ __('messages.my_late_applications') }}
        </a>

        <a href="{{ url('/user/apply-late') }}"
          class="flex items-center w-full px-3 py-2 text-sm font-medium rounded-md transition-colors duration-200 {{ request()->routeIs('/user/apply-late.*') ? 'bg-gray-900 dark:bg-gray-700 !text-white' : 'text-gray-300 dark:text-gray-400 hover:bg-gray-700 dark:hover:bg-gray-600 hover:text-white' }}">
          <x-feathericon-calendar class="h-5 w-5 mr-2" />
          {{ __('messages.apply_late') }}
        </a>

        <a href="{{ url('/user/profile') }}"
          class="flex items-center w-full px-3 py-2 text-sm font-medium rounded-md transition-colors duration-200 {{ request()->routeIs('/user/profile.*') ? 'bg-gray-900 dark:bg-gray-700 !text-white' : 'text-gray-300 dark:text-gray-400 hover:bg-gray-700 dark:hover:bg-gray-600 hover:text-white' }}">
          <x-feathericon-user class="h-5 w-5 mr-2" />
          {{ __('messages.profile') }}
        </a>
        </nav>
      </div>
    </aside>