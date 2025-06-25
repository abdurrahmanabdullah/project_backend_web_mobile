<?php
  
  namespace App\Models;
  
  use Illuminate\Support\Str;
  use Illuminate\Database\Eloquent\Factories\HasFactory;
  use Illuminate\Database\Eloquent\Model;
  
  use Illuminate\Database\Eloquent\Concerns\HasUuids;
  
  class Status extends Model
  {
      use HasUuids, HasFactory;
  
      protected $table = 'statuses';
      public $incrementing = false;
      protected $keyType = 'string';

      protected $fillable = ['name'];
  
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
  
      
    public function lateApplications()
    {
        return $this->hasMany(LateApplication::class);
    }
  }