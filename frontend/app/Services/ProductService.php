<?php
  
  namespace App\Services;
  
  use App\Models\Product;
  use Illuminate\Support\Facades\DB;
  use Illuminate\Support\Collection;
  
  class ProductService
  {
      /**
       * Get all products
       * 
       * @return Collection
       */
      public function getProducts()
      {
          $query = Product::query()
              ->select(['id', 'name', 'description', 'price', 'category_id', 'stock'])
              ->with(['category']);
              
          $products = $query->get();
          
          return $products;
      }
  }