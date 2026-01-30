<<<<<<< HEAD
<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Role extends Model 
{
    protected $fillable = [
        'name'
    ];

    public $timestamps = false;

    public function user() 
    {
        return $this->hasMany(User::class);
    }
=======
<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Role extends Model 
{
    protected $fillable = [
        'name'
    ];

    public $timestamps = false;

    public function user() 
    {
        return $this->hasMany(User::class);
    }
>>>>>>> 71f7ce1 (Initial commit)
}