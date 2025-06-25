<?php
  namespace App\Models;
  
  use Illuminate\Support\Str;
  use Illuminate\Database\Eloquent\Factories\HasFactory;
  use Illuminate\Database\Eloquent\SoftDeletes;
  use Illuminate\Foundation\Auth\User as Authenticatable;
  use Illuminate\Notifications\Notifiable;
  use Laravel\Sanctum\HasApiTokens;
  use Illuminate\Database\Eloquent\Concerns\HasUuids;
  
  class User extends Authenticatable
  {
      use HasUuids, HasApiTokens, HasFactory, Notifiable, SoftDeletes;

      protected $table = 'users';
      public $incrementing = false;
      protected $keyType = 'string';
  
      protected $fillable = ['name', 'first_name', 'last_name', 'username', 'email', 'phone', 'password', 'role', 'image', 'bio', 'is_active', 'email_verified', 'email_verified_at', 'email_verification_token', 'reset_password_token', 'refresh_token', 'country_code', 'language', 'timezone', 'work_schedule_id'];
  
      protected $hidden = ['password', 'remember_token', 'email_verification_token', 'reset_password_token', 'refresh_token'];
  
      protected $casts = ['id' => 'string',
        'is_active' => 'boolean',
        'email_verified' => 'boolean',
        'email_verified_at' => 'datetime',
        'created_at' => 'datetime',
        'updated_at' => 'datetime',
        'deleted_at' => 'datetime',
        'work_schedule_id' => 'string'];
  
      public static function boot() {
        parent::boot();
        static::creating(function ($model) {
            if (!$model->id) {
                $model->id = Str::uuid()->toString();
            }
        });
      }
  
      
    public function dailyAttendances()
    {
        return $this->hasMany(DailyAttendance::class);
    }

    public function lateApplications()
    {
        return $this->hasMany(LateApplication::class);
    }

    public function appNotifications()
    {
        return $this->hasMany(AppNotification::class);
    }

    public function department()
    {
        return $this->belongsTo(Department::class);
    }

    public function designation()
    {
        return $this->belongsTo(Designation::class);
    }

    public function workSchedule()
    {
        return $this->belongsTo(WorkSchedule::class);
    }
  }