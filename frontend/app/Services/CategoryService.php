<?php
  
  namespace App\Services;
  
  use App\Models\Category;
  use Illuminate\Support\Facades\DB;
  use Illuminate\Support\Collection;
  
  class CategoryService
  {
      /**
       * Get all categories
       * 
       * @return Collection
       */
      public function getCategories()
      {
          $query = Category::query()
              ->select(['id', 'name', 'created_at']);
              
          $categories = $query->get();
          
          return $categories;
      }
  }