<?php
  
  namespace App\Services;
  
  use App\Models\User;
  use Illuminate\Support\Facades\DB;
  use Illuminate\Support\Collection;
  
  class UserService
  {
      /**
       * Get all active users
       * 
       * @return Collection
       */
      public function getActiveUsers()
      {
          $query = User::query()
              ->select(['id', 'name', 'email', 'role'])
              ->where('is_active', true);  // Using boolean true instead of $true
              
          $users = $query->get();
          
          return $users;
      }
  }