<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;
use App\Models\Supplier;

class Expense extends Model
{
    use SoftDeletes;

    protected $fillable = [

        'voucher_no',
        'expense_title',
        'category',

        'supplier_id',

        'recipient_type',
        'payment_method',
        'reference_no',
        'cash_book',
        'currency',
        'description',
        'amount',
        'expense_date',
        'delivery_note_no',
        'attachment',
        'status',
        'created_by',
        'updated_by'
    ];



    /*
    |--------------------------------------------------------------------------
    | Supplier Relation
    |--------------------------------------------------------------------------
    */

    public function supplier()
    {
        return $this->belongsTo(Supplier::class);
    }
}