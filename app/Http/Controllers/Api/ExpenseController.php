<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Expense;
use App\Models\Supplier;
class ExpenseController extends Controller
{
    /**
     * Display a listing of the resource.
     */public function index()
{
    $expenses = \DB::table('expenses')
        ->leftJoin('suppliers', 'expenses.supplier_id', '=', 'suppliers.id')

        ->select(
            'expenses.*',
            'suppliers.supplier_name'
        )

        ->orderBy('expenses.id', 'desc')

        ->get();

    return response()->json([
        'success' => true,
        'data' => $expenses
    ]);
}

    public function allSuppliers()
    {
        $suppliers = Supplier::latest()->get();

        return response()->json([
            'success' => true,
            'data' => $suppliers
        ]);
    }
    /**
     * Store a newly created resource in storage.
     */
   public function store(Request $request)
{
    try {

        $expense = Expense::create([

            'voucher_no'       => $request->voucher_no,

            'expense_title'    => $request->expense_title,

            'category'         => $request->category,

            'supplier_id' => $request->supplier_id,

            'recipient_type'   => $request->recipient_type,

            'payment_method'   => $request->payment_method,

            'reference_no'     => $request->reference_no,

            'cash_book'        => $request->cash_book,

            'currency'         => 'KES',

            'description'      => $request->description,

            'amount'           => $request->amount,

            'expense_date'     => $request->expense_date,

            'delivery_note_no' => $request->delivery_note_no,

            'status'           => 'pending',

            'created_by'       => 1

        ]);

        return response()->json([
            'success' => true,
            'data' => $expense
        ]);

    } catch (\Throwable $e) {

        return response()->json([
            'success' => false,
            'message' => $e->getMessage()
        ], 500);
    }
}

    /**
     * Display the specified resource.
     */
    public function show(string $id)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, string $id)
    {
        //
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(string $id)
    {
        //
    }
}
