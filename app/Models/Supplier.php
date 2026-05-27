<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;

class Supplier extends Model
{
    use SoftDeletes;

    protected $fillable = [

        'supplier_name',
        'supplier_code',
        'category',
        'contact_person',
        'phone',
        'email',
        'address',
        'kra_pin',
        'status',
        'created_by',
        'updated_by'
    ];

    public function expenses()
    {
        return $this->hasMany(Expense::class);
    }
}