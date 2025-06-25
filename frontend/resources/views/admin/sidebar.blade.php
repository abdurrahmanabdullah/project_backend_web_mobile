
    <aside class="fixed top-0 left-0 flex flex-col w-16 h-screen py-4 space-y-2 transition-all duration-300 bg-gray-800 dark:bg-gray-900 lg:w-64 overflow-y-auto">
      <div class="h-full flex flex-col">
        
      <div class="flex items-center justify-center px-4 py-6 lg:justify-start">
        <a href="{{ route('admin.dashboard') }}" class="hidden text-xl font-bold text-white lg:block">
          {{ config('app.name') }} Admin
        </a>
      </div>
        <nav class="flex-1 px-2 py-4 space-y-1">
          
        <a href="{{ url('/admin/dashboard') }}"
          class="flex items-center w-full px-3 py-2 text-sm font-medium rounded-md transition-colors duration-200 {{ request()->routeIs('/admin/dashboard.*') ? 'bg-gray-900 dark:bg-gray-700 !text-white' : 'text-gray-300 dark:text-gray-400 hover:bg-gray-700 dark:hover:bg-gray-600 hover:text-white' }}">
          <x-feathericon-grid class="h-5 w-5 mr-2" />
          {{ __('messages.dashboard') }}
        </a>

        <a href="{{ url('/admin/notifications') }}"
          class="flex items-center w-full px-3 py-2 text-sm font-medium rounded-md transition-colors duration-200 {{ request()->routeIs('/admin/notifications.*') ? 'bg-gray-900 dark:bg-gray-700 !text-white' : 'text-gray-300 dark:text-gray-400 hover:bg-gray-700 dark:hover:bg-gray-600 hover:text-white' }}">
          <x-feathericon-bell class="h-5 w-5 mr-2" />
          {{ __('messages.notification') }}
        </a>

        <a href="{{ url('/admin/departments') }}"
          class="flex items-center w-full px-3 py-2 text-sm font-medium rounded-md transition-colors duration-200 {{ request()->routeIs('/admin/departments.*') ? 'bg-gray-900 dark:bg-gray-700 !text-white' : 'text-gray-300 dark:text-gray-400 hover:bg-gray-700 dark:hover:bg-gray-600 hover:text-white' }}">
          <x-feathericon-layers class="h-5 w-5 mr-2" />
          {{ __('messages.departments') }}
        </a>

        <a href="{{ url('/admin/designations') }}"
          class="flex items-center w-full px-3 py-2 text-sm font-medium rounded-md transition-colors duration-200 {{ request()->routeIs('/admin/designations.*') ? 'bg-gray-900 dark:bg-gray-700 !text-white' : 'text-gray-300 dark:text-gray-400 hover:bg-gray-700 dark:hover:bg-gray-600 hover:text-white' }}">
          <x-feathericon-tag class="h-5 w-5 mr-2" />
          {{ __('messages.designations') }}
        </a>

        <a href="{{ url('/admin/attendances') }}"
          class="flex items-center w-full px-3 py-2 text-sm font-medium rounded-md transition-colors duration-200 {{ request()->routeIs('/admin/attendances.*') ? 'bg-gray-900 dark:bg-gray-700 !text-white' : 'text-gray-300 dark:text-gray-400 hover:bg-gray-700 dark:hover:bg-gray-600 hover:text-white' }}">
          <x-feathericon-calendar class="h-5 w-5 mr-2" />
          {{ __('messages.daily_attendance') }}
        </a>

        <a href="{{ url('/admin/late-applications') }}"
          class="flex items-center w-full px-3 py-2 text-sm font-medium rounded-md transition-colors duration-200 {{ request()->routeIs('/admin/late-applications.*') ? 'bg-gray-900 dark:bg-gray-700 !text-white' : 'text-gray-300 dark:text-gray-400 hover:bg-gray-700 dark:hover:bg-gray-600 hover:text-white' }}">
          <x-feathericon-clipboard class="h-5 w-5 mr-2" />
          {{ __('messages.late_application') }}
        </a>

        <a href="{{ url('/admin/work-schedules') }}"
          class="flex items-center w-full px-3 py-2 text-sm font-medium rounded-md transition-colors duration-200 {{ request()->routeIs('/admin/work-schedules.*') ? 'bg-gray-900 dark:bg-gray-700 !text-white' : 'text-gray-300 dark:text-gray-400 hover:bg-gray-700 dark:hover:bg-gray-600 hover:text-white' }}">
          <x-feathericon-clipboard class="h-5 w-5 mr-2" />
          {{ __('messages.work_schedule') }}
        </a>

        <a href="{{ url('/admin/holidays') }}"
          class="flex items-center w-full px-3 py-2 text-sm font-medium rounded-md transition-colors duration-200 {{ request()->routeIs('/admin/holidays.*') ? 'bg-gray-900 dark:bg-gray-700 !text-white' : 'text-gray-300 dark:text-gray-400 hover:bg-gray-700 dark:hover:bg-gray-600 hover:text-white' }}">
          <x-feathericon-clipboard class="h-5 w-5 mr-2" />
          {{ __('messages.holidays') }}
        </a>

        <a href="{{ url('/admin/users') }}"
          class="flex items-center w-full px-3 py-2 text-sm font-medium rounded-md transition-colors duration-200 {{ request()->routeIs('/admin/users.*') ? 'bg-gray-900 dark:bg-gray-700 !text-white' : 'text-gray-300 dark:text-gray-400 hover:bg-gray-700 dark:hover:bg-gray-600 hover:text-white' }}">
          <x-feathericon-users class="h-5 w-5 mr-2" />
          {{ __('messages.users') }}
        </a>

        <a href="{{ url('/admin/settings') }}"
          class="flex items-center w-full px-3 py-2 text-sm font-medium rounded-md transition-colors duration-200 {{ request()->routeIs('/admin/settings.*') ? 'bg-gray-900 dark:bg-gray-700 !text-white' : 'text-gray-300 dark:text-gray-400 hover:bg-gray-700 dark:hover:bg-gray-600 hover:text-white' }}">
          <x-feathericon-settings class="h-5 w-5 mr-2" />
          {{ __('messages.settings') }}
        </a>
        </nav>
      </div>
    </aside>