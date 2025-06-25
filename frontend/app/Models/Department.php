<?php
  
  namespace App\Models;
  
  use Illuminate\Support\Str;
  use Illuminate\Database\Eloquent\Factories\HasFactory;
  use Illuminate\Database\Eloquent\Model;
  use Illuminate\Database\Eloquent\SoftDeletes;
  use Illuminate\Database\Eloquent\Concerns\HasUuids;
  
  class Department extends Model
  {
      use HasUuids, HasFactory, SoftDeletes;
  
      protected $table = 'departments';
      public $incrementing = false;
      protected $keyType = 'string';

      protected $fillable = ['name'];
  
      protected $casts = [
          'id' => 'string',
        'created_at' => 'datetime',
        'updated_at' => 'datetime',
        'deleted_at' => 'datetime'
      ];
      
      public static function boot() {
        parent::boot();

        static::creating(function ($model) {
            if (!$model->id) {
                $model->id = Str::uuid()->toString();
            }
        });
      }
  
      
    public function designations()
    {
        return $this->hasMany(Designation::class);
    }

    public function users()
    {
        return $this->hasMany(User::class);
    }
  }