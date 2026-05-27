<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;

use App\Models\Income;
use App\Models\Expense;
use App\Models\Payroll;
use App\Models\Student;

use Barryvdh\DomPDF\Facade\Pdf;
use Maatwebsite\Excel\Facades\Excel;

use App\Exports\FeeReportExport;
use App\Exports\ExpenseReportExport;
use App\Exports\IncomeExpenseExport;
use App\Exports\PayrollReportExport;

class ReportController extends Controller
{
    /* =========================================================
       SAFE DATE FILTER HELPER
    ========================================================= */

    private function applyDateFilter($query, $column, $from, $to)
    {
        if ($from && $to) {
            return $query->whereBetween($column, [$from, $to]);
        }
        return $query;
    }

    /* =========================================================
       DASHBOARD SUMMARY
    ========================================================= */

    public function summary(Request $request)
    {
        $from = $request->from;
        $to   = $request->to;

        $income = $this->applyDateFilter(Income::query(), 'payment_date', $from, $to)
            ->sum('amount');

        $expense = $this->applyDateFilter(Expense::query(), 'expense_date', $from, $to)
            ->sum('amount');

        $payroll = $this->applyDateFilter(Payroll::query(), 'created_at', $from, $to)
            ->sum('net_salary');

        return response()->json([
            'success' => true,
            'data' => [
                'income'     => $income,
                'expense'    => $expense,
                'payroll'    => $payroll,
                'net_profit' => $income - ($expense + $payroll)
            ]
        ]);
    }

    /* =========================================================
       INCOME REPORT
    ========================================================= */

    public function incomeReport(Request $request)
    {
        $data = $this->applyDateFilter(
            Income::with('student')->where('status', '!=', 'void'),
            'payment_date',
            $request->from,
            $request->to
        )
        ->latest()
        ->get();

        return response()->json([
            'success' => true,
            'data' => $data
        ]);
    }

    /* =========================================================
       EXPENSE REPORT
    ========================================================= */

    public function expenseReport(Request $request)
    {
        $data = $this->applyDateFilter(
            Expense::query(),
            'expense_date',
            $request->from,
            $request->to
        )
        ->latest()
        ->get();

        return response()->json([
            'success' => true,
            'data' => $data
        ]);
    }

    /* =========================================================
       PAYROLL REPORT
    ========================================================= */
    public function dashboardStats()
{
    $totalCollected =
        Income::sum('amount');

    $totalExpenses =
        Expense::sum('amount');

    $totalStudents =
        Student::count();

    // Example Outstanding
    $outstanding = 44700;

    $outstandingStudents = 41;

    return response()->json([

        'success' => true,

        'data' => [

            'total_collected' => $totalCollected,

            'outstanding' => $outstanding,

            'outstanding_students' => $outstandingStudents,

            'total_students' => $totalStudents,

            'total_expenses' => $totalExpenses

        ]
    ]);
}
    public function payrollReport(Request $request)
    {
        $data = $this->applyDateFilter(
            Payroll::with('employee'),
            'created_at',
            $request->from,
            $request->to
        )
        ->latest()
        ->get();

        return response()->json([
            'success' => true,
            'data' => $data
        ]);
    }

    /* =========================================================
       FINANCIAL REPORT
    ========================================================= */

    public function financialReport(Request $request)
    {
        $from = $request->from;
        $to   = $request->to;

        $income = $this->applyDateFilter(Income::query(), 'payment_date', $from, $to)
            ->sum('amount');

        $expense = $this->applyDateFilter(Expense::query(), 'expense_date', $from, $to)
            ->sum('amount');

        $payroll = $this->applyDateFilter(Payroll::query(), 'created_at', $from, $to)
            ->sum('net_salary');

        return response()->json([
            'success' => true,
            'data' => [
                'income'     => $income,
                'expense'    => $expense,
                'payroll'    => $payroll,
                'net_profit' => $income - ($expense + $payroll),
                'from'       => $from,
                'to'         => $to
            ]
        ]);
    }

    /* =========================================================
       EXPORT FEE REPORT
    ========================================================= */

    public function exportFee(Request $request)
    {
        $from   = $request->from;
        $to     = $request->to;
        $format = $request->format;

        $data = Income::with('student')
            ->where('status', '!=', 'void')
            ->when($from && $to, function ($q) use ($from, $to) {
                $q->whereBetween('payment_date', [$from, $to]);
            })
            ->latest()
            ->get();

        if ($format === 'pdf') {
            $pdf = Pdf::loadView('reports.fee-pdf', compact('data', 'from', 'to'));
            return $pdf->download('fee-report.pdf');
        }

        return Excel::download(new FeeReportExport($data), 'fee-report.xlsx');
    }

    /* =========================================================
       EXPENSE EXPORT
    ========================================================= */

    public function exportExpense(Request $request)
    {
        $from   = $request->from;
        $to     = $request->to;
        $format = $request->format;

        $data = Expense::query()
            ->when($from && $to, function ($q) use ($from, $to) {
                $q->whereBetween('expense_date', [$from, $to]);
            })
            ->latest()
            ->get();

        if ($format === 'pdf') {
            $pdf = Pdf::loadView('reports.expense-pdf', compact('data', 'from', 'to'));
            return $pdf->download('expense-report.pdf');
        }

        return Excel::download(new ExpenseReportExport($data), 'expense-report.xlsx');
    }

    /* =========================================================
       INCOME EXPENSE EXPORT
    ========================================================= */

    public function exportIncomeExpense(Request $request)
    {
        $from   = $request->from;
        $to     = $request->to;
        $format = $request->format;

        $income = Income::where('status', '!=', 'void')
            ->when($from && $to, fn($q) => $q->whereBetween('payment_date', [$from, $to]))
            ->sum('amount');

        $expense = Expense::when($from && $to, fn($q) => $q->whereBetween('expense_date', [$from, $to]))
            ->sum('amount');

        $payroll = Payroll::when($from && $to, fn($q) => $q->whereBetween('created_at', [$from, $to]))
            ->sum('net_salary');

        $data = [
            'income'     => $income,
            'expense'    => $expense,
            'payroll'    => $payroll,
            'net_profit' => $income - ($expense + $payroll)
        ];

        if ($format === 'pdf') {
            $pdf = Pdf::loadView('reports.income-expense-pdf', compact('data', 'from', 'to'));
            return $pdf->download('income-expense-report.pdf');
        }

        return Excel::download(new IncomeExpenseExport($data), 'income-expense-report.xlsx');
    }

    /* =========================================================
       PAYROLL EXPORT
    ========================================================= */

    public function exportPayroll(Request $request)
    {
        $from   = $request->from;
        $to     = $request->to;
        $format = $request->format;

        $data = Payroll::with('employee')
            ->when($from && $to, function ($q) use ($from, $to) {
                $q->whereBetween('created_at', [$from, $to]);
            })
            ->latest()
            ->get();

        if ($format === 'pdf') {
            $pdf = Pdf::loadView('reports.payroll-pdf', compact('data', 'from', 'to'));
            return $pdf->download('payroll-report.pdf');
        }

        return Excel::download(new PayrollReportExport($data), 'payroll-report.xlsx');
    }
}