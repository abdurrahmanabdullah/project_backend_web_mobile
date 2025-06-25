<?php
  
  namespace App\Models;
  
  use Illuminate\Support\Str;
  use Illuminate\Database\Eloquent\Factories\HasFactory;
  use Illuminate\Database\Eloquent\Model;
  
  use Illuminate\Database\Eloquent\Concerns\HasUuids;
  
  class Setting extends Model
  {
      use HasUuids, HasFactory;
  
      protected $table = 'settings';
      public $incrementing = false;
      protected $keyType = 'string';

      protected $fillable = ['site_name', 'site_description', 'site_logo', 'site_favicon', 'contact_email', 'contact_phone'];
  
      protected $casts = [
          'id' => 'string',
        'created_at' => 'datetime',
        'updated_at' => 'datetime'
      ];
      
      public static function boot() {
        parent::boot();

        static::creating(function ($model) {
            if (!$model->id) {
                $model->id = Str::uuid()->toString();
            }
        });
      }
  
      
  }