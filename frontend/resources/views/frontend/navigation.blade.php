
        <!-- Top Promotional Bar -->
        <div class="bg-blue-600 text-white py-2">
          <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <div class="flex justify-center items-center text-sm">
              <span class="flex items-center">
                🚚 Free shipping on orders over $50! | 📞 Call us: +1-234-567-8900
              </span>
            </div>
          </div>
        </div>

        <nav class="bg-white shadow-lg border-b-2 border-blue-100 sticky top-0 z-50">
          <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <div class="flex justify-between h-20">
              <div class="flex items-center">
                <a href="{{ route('home') }}" class="flex-shrink-0 flex items-center">
                  <img class="h-12 w-auto" src="{{ asset('logo.png') }}" alt="{{ config('app.name') }}">
                </a>
                
                <!-- Search Bar -->
                <div class="hidden md:flex items-center ml-8 flex-1 max-w-lg">
                  <div class="relative w-full">
                    <input type="text" placeholder="Search products..." class="w-full pl-10 pr-4 py-3 border-2 border-gray-200 rounded-full focus:border-blue-500 focus:outline-none">
                    <svg class="absolute left-3 top-1/2 transform -translate-y-1/2 w-5 h-5 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"/>
                    </svg>
                  </div>
                </div>
              </div>
       
              <div class="flex items-center space-x-4">
                
          <!-- Cart & Wishlist Buttons -->
          <div class="hidden md:flex items-center space-x-3">
            <!-- Wishlist Button -->
            <button onclick="viewWishlist()" class="relative inline-flex items-center px-3 py-2 text-sm font-medium text-gray-500 hover:text-red-500 hover:bg-red-50 rounded-lg transition-all duration-200">
              <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4.318 6.318a4.5 4.5 0 000 6.364L12 20.364l7.682-7.682a4.5 4.5 0 00-6.364-6.364L12 7.636l-1.318-1.318a4.5 4.5 0 00-6.364 0z"></path>
              </svg>
              <span class="wishlist-counter ml-1 bg-red-500 text-white text-xs font-bold py-1 px-2 rounded-full min-w-[20px] text-center">0</span>
            </button>

            <!-- Cart Button -->
            <button onclick="viewCart()" class="relative inline-flex items-center px-3 py-2 text-sm font-medium text-gray-500 hover:text-blue-600 hover:bg-blue-50 rounded-lg transition-all duration-200">
              <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 3h2l.4 2M7 13h10l4-8H5.4m0 0L7 13m0 0l-1.5 6M7 13l-1.5-6m0 0h16M17 21a2 2 0 11-4 0 2 2 0 014 0zM9 21a2 2 0 11-4 0 2 2 0 014 0z"></path>
              </svg>
              <span class="cart-counter ml-1 bg-blue-500 text-white text-xs font-bold py-1 px-2 rounded-full min-w-[20px] text-center">0</span>
            </button>
          </div>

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
                <!-- Mobile menu button -->
                <button id="mobile-menu-button" type="button" class="md:hidden inline-flex items-center justify-center p-2 rounded-md text-gray-400 hover:text-gray-500 hover:bg-gray-100 focus:outline-none focus:ring-2 focus:ring-inset focus:ring-blue-500">
                  <svg class="block h-6 w-6" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16" />
                  </svg>
                </button>
                
                @guest
                <div class="hidden md:flex md:items-center space-x-2">
                  <a href="{{ route('login') }}" class="inline-flex items-center px-4 py-2 text-sm font-medium text-blue-600 border border-blue-600 rounded-lg hover:bg-blue-50 transition-colors duration-200">
                      <x-feathericon-log-in class="w-5 h-5 mr-2" />
                      <span>{{ __('messages.login') }}</span>
                  </a>
                  <a href="{{ route('register') }}" class="inline-flex items-center px-4 py-2 text-sm font-medium text-white bg-blue-600 border border-transparent rounded-lg hover:bg-blue-700 transition-colors duration-200">
                      <x-feathericon-user-plus class="w-5 h-5 mr-2" />
                      <span>{{ __('messages.register') }}</span>
                  </a>
                </div>
                @else
                <div class="relative flex items-center space-x-4">
                    <div class="relative group">
                        <button class="flex items-center focus:outline-none">
                            <img src="{{ Auth::user()->image ?? '/default-avatar.png' }}" alt="User Avatar" class="w-8 h-8 mr-2 rounded-full">
                            <span class="hidden md:block text-gray-700">{{ Auth::user()->name }}</span>
                        </button>
        
                        <div class="absolute right-0 z-10 hidden w-[250px] py-2 mt-2 bg-white rounded-lg shadow-md group-focus-within:block group-hover:block">
                            <div class="flex items-center px-4 py-2">
                                <img src="{{ Auth::user()->image ?? '/default-avatar.png' }}" alt="User Avatar" class="w-10 h-10 mr-3 rounded-full">
                                <div>
                                    <span class="block font-medium text-gray-800">{{ Auth::user()->name }}</span>
                                    <span class="block text-sm text-gray-500">{{ Auth::user()->email }}</span>
                                </div>
                            </div>
                            <hr class="my-2 border-gray-300" />
                            
                            
                      <!-- Cart & Wishlist in dropdown for mobile -->
                      <button onclick="viewCart()" class="block w-full px-4 py-2 text-sm text-left text-gray-700 hover:bg-gray-100 md:hidden">
                        <svg class="inline w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 3h2l.4 2M7 13h10l4-8H5.4m0 0L7 13m0 0l-1.5 6M7 13l-1.5-6m0 0h16M17 21a2 2 0 11-4 0 2 2 0 014 0zM9 21a2 2 0 11-4 0 2 2 0 014 0z"></path>
                        </svg>
                        My Cart (<span class="cart-counter">0</span>)
                      </button>
                      
                      <button onclick="viewWishlist()" class="block w-full px-4 py-2 text-sm text-left text-gray-700 hover:bg-gray-100 md:hidden">
                        <svg class="inline w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4.318 6.318a4.5 4.5 0 000 6.364L12 20.364l7.682-7.682a4.5 4.5 0 00-6.364-6.364L12 7.636l-1.318-1.318a4.5 4.5 0 00-6.364 0z"></path>
                        </svg>
                        My Wishlist (<span class="wishlist-counter">0</span>)
                      </button>
                      
                      <hr class="my-2 border-gray-300" />
                            
                            
                            
                            <form method="POST" action="{{ route('logout') }}">
                                @csrf
                                <button type="submit" class="block w-full px-4 py-2 text-sm text-left text-gray-700 hover:bg-gray-100">
                                    <x-feathericon-log-out class="inline w-5 h-5 mr-2" />
                                    {{ __('messages.logout') }}
                                </button>
                            </form>
                        </div>
                    </div>
                </div>
                @endguest
              </div>
            </div>

            <!-- Category Navigation -->
            <div class="hidden md:flex border-t border-gray-200 py-4">
              <div class="flex items-center space-x-8">
                
              </div>
            </div>
          </div>
          
          <!-- Mobile menu -->
          <div id="mobile-menu" class="hidden md:hidden">
            <div class="pt-2 pb-3 space-y-1 px-4">
              
              
          <!-- Mobile Cart & Wishlist for Guest Users -->
          @guest
          <hr class="my-2 border-gray-300" />
          <button onclick="viewCart()" class="flex items-center w-full px-3 py-2 text-base font-medium text-gray-700 hover:bg-gray-100 hover:text-gray-900">
            <svg class="h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 3h2l.4 2M7 13h10l4-8H5.4m0 0L7 13m0 0l-1.5 6M7 13l-1.5-6m0 0h16M17 21a2 2 0 11-4 0 2 2 0 014 0zM9 21a2 2 0 11-4 0 2 2 0 014 0z"></path>
            </svg>
            <span>My Cart (<span class="cart-counter">0</span>)</span>
          </button>
          
          <button onclick="viewWishlist()" class="flex items-center w-full px-3 py-2 text-base font-medium text-gray-700 hover:bg-gray-100 hover:text-gray-900">
            <svg class="h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4.318 6.318a4.5 4.5 0 000 6.364L12 20.364l7.682-7.682a4.5 4.5 0 00-6.364-6.364L12 7.636l-1.318-1.318a4.5 4.5 0 00-6.364 0z"></path>
            </svg>
            <span>My Wishlist (<span class="wishlist-counter">0</span>)</span>
          </button>
          @endguest
            </div>
            
            @guest
            <div class="pt-4 pb-3 border-t border-gray-200">
              <div class="flex items-center px-4 space-x-3">
                <a href="{{ route('login') }}" class="block w-full px-4 py-2 text-base font-medium text-center text-blue-600 border border-blue-600 rounded-md hover:bg-blue-50">
                  {{ __('messages.login') }}
                </a>
                <a href="{{ route('register') }}" class="block w-full px-4 py-2 text-base font-medium text-center text-white bg-blue-600 border border-transparent rounded-md hover:bg-blue-700">
                  {{ __('messages.register') }}
                </a>
              </div>
            </div>
            @endguest
          </div>
        </nav>
        
    <script>
      document.addEventListener('DOMContentLoaded', function() {
        // Mobile menu toggle
        const menuButton = document.getElementById('mobile-menu-button');
        const mobileMenu = document.getElementById('mobile-menu');
        
        if (menuButton && mobileMenu) {
          menuButton.addEventListener('click', function() {
            if (mobileMenu.classList.contains('hidden')) {
              mobileMenu.classList.remove('hidden');
              mobileMenu.classList.add('block');
            } else {
              mobileMenu.classList.remove('block');
              mobileMenu.classList.add('hidden');
            }
          });
        }
      });
    </script>
    