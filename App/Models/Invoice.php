<<<<<<< HEAD
<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Invoice extends Model 
{
    protected $fillable = [
        'order_id',
        'user_id',
        'price'
    ];

    public $timestamps = false;
=======
<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Invoice extends Model 
{
    protected $fillable = [
        'order_id',
        'user_id',
        'price'
    ];

    public $timestamps = false;
>>>>>>> 71f7ce1 (Initial commit)
}