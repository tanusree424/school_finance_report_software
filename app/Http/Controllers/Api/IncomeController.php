<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Income;
use Carbon\Carbon;
use Illuminate\Support\Facades\Log;

class IncomeController extends Controller
{
    /**
     * Display a listing of the resource.
     */public function index()
{
    $incomes = Income::with('student')->get();

    return response()->json([
        'success' => true,
        'data' => $incomes
    ]);
}
    /**
     * Store a newly created resource in storage.
     */
public function store(Request $request)
{
    $income = Income::create([
        'student_id' => $request->student_id,
        'fee_type' => $request->fee_type,
        'payment_method' => $request->payment_method,
        'amount' => $request->amount,
        'payment_date' => $request->payment_date,
        'status' => 'active',
       'created_by' => auth()->id() ?? null,
    ]);

    return response()->json([
        'success' => true,
        'data' => $income
    ]);
}

    /**
     * Display the specified resource.
     */
   public function voidIncome(Request $request, $id)
{
    $income = Income::findOrFail($id);

    $income->update([
        'status' => 'void',
        'void_reason' => $request->reason,
        'updated_by' => auth()->id() ?? null
    ]);

    return response()->json([
        'success' => true,
        'message' => 'Income voided successfully'
    ]);
}

public function show(string $id)
    {
        //
    }

public function todayIncome()
{
    try {

        $today = now()->toDateString();
        Log::info('todayIncome called');

        $total = Income::whereDate('payment_date', $today)
            ->where('status', 'active')
            ->sum('amount');

        return response()->json([
            'success' => true,
            'total' => $total
        ]);

    } catch (\Throwable $e) {
    Log::error($e->getMessage());
        return response()->json([
            'success' => false,
            'message' => $e->getMessage()

        ], 500);
    }
    }    /**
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
