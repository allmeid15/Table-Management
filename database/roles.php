<<<<<<< HEAD
<?php

require "../vendor/autoload.php";
require "../Bootstrap.php";

use Illuminate\Database\Capsule\Manager as Capsule;

Capsule::schema()->create('roles', function($table) {
    $table->id();
    $table->string('name', 30)->unique();
=======
<?php

require "../vendor/autoload.php";
require "../Bootstrap.php";

use Illuminate\Database\Capsule\Manager as Capsule;

Capsule::schema()->create('roles', function($table) {
    $table->id();
    $table->string('name', 30)->unique();
>>>>>>> 71f7ce1 (Initial commit)
});