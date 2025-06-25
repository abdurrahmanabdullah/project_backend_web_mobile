<?php
  
  namespace App\Services;
  
  use App\Models\Order;
  use App\Models\OrderItem;
  use App\Models\OrderTransaction;
  use App\Models\Product;
  use App\Models\User;
  use App\Models\Category;
  use Illuminate\Support\Facades\DB;
  use Illuminate\Support\Str;
  
  class AdminPOSTerminalService
  {
      /**
       * Get data for POS terminal index page
       *
       * @param string $userId
       * @return array
       */
      public function index(string $userId)
      {
          // Get products
          $products = Product::with('category')->get();
          
          // Get categories
          $categories = Category::all();
          
          // Get active users
          $users = User::where('is_active', true)->get();
          
          // Return sequential array for destructuring
          return [
              $products,
              $categories,
              $users
          ];
      }
  
      /**
       * Create a new order from POS terminal
       *
       * @param string $userId
       * @param array $params
       * @return array
       */
      public function createOrder(string $userId, array $params)
      {
          // Start database transaction
          DB::beginTransaction();
          
          try {
              // Create order
              $order = Order::create([
                  'user_id' => $params['user_id'],
                  'total_amount' => $params['total_amount'],
                  'order_date' => now(),
                  'status' => 'completed'
              ]);
              
              // Create transaction record
              $transaction = OrderTransaction::create([
                  'order_id' => $order->id,
                  'payment_method' => $params['payment_method'],
                  'payment_status' => $params['payment_status'],
                  'transaction_id' => $params['transaction_id'] ?? Str::uuid()->toString(),
              ]);
              
              // Create order items and update inventory
              $orderItems = [];
              foreach ($params['items'] as $item) {
                  $orderItems[] = OrderItem::create([
                      'order_id' => $order->id,
                      'product_id' => $item['product_id'],
                      'quantity' => $item['quantity'],
                      'price' => $item['price']
                  ]);
                  
                  // Update product inventory
                  $product = Product::findOrFail($item['product_id']);
                  $product->update([
                      'stock' => $product->stock - $item['quantity']
                  ]);
              }
              
              DB::commit();
              
              return [
                  'order' => $order,
                  'transaction' => $transaction,
                  'orderItems' => $orderItems
              ];
          } catch (\Exception $e) {
              DB::rollback();
              throw $e;
          }
      }
      
      /**
       * Search products
       *
       * @param array $params
       * @return \Illuminate\Database\Eloquent\Collection
       */
      public function searchProducts(array $params)
      {
          $query = Product::query()
              ->select([
                  'id',
                  'name',
                  'description',
                  'price',
                  'category_id',
                  'stock'
              ]);
          
          if (!empty($params['query'])) {
              $query->where('name', 'like', '%' . $params['query'] . '%');
          }
          
          if (!empty($params['category_id'])) {
              $query->where('category_id', $params['category_id']);
          }
          
          $query->with(['category']);
          
          $products = $query->get();
          
          return $products;
      }
      
      /**
       * Get receipt details
       *
       * @param string $id
       * @return Order
       */
      public function getReceipt(string $id)
      {
          $receipt = Order::with([
              'user:id,name,email',
              'order_items' => function($query) {
                  $query->with(['product:id,name,description']);
              },
              'transaction'
          ])->findOrFail($id);
          
          return $receipt;
      }
  }