<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Employee;
use App\Models\Payroll;
use Barryvdh\DomPDF\Facade\Pdf;

use Illuminate\Http\Request;

class PayrollController extends Controller
{

    /* =========================
       PAYROLL LIST
    ========================= */

   public function runPayroll(Request $request)
    {
        $month = $request->payroll_month;

        if (!$month) {

            return response()->json([
                'success' => false,
                'message' => 'Payroll month required'
            ]);
        }

        $employees = Employee::where('status', 'active')->get();

        if ($employees->count() == 0) {

            return response()->json([
                'success' => false,
                'message' => 'No active employees found'
            ]);
        }

        foreach ($employees as $employee) {

            $alreadyExists = Payroll::where('employee_id', $employee->id)
                ->where('payroll_month', $month)
                ->exists();

            if ($alreadyExists) {
                continue;
            }

            $basicSalary = $employee->basic_salary;

            /*
            |--------------------------------------------------------------------------
            | CALCULATIONS
            |--------------------------------------------------------------------------
            */

            $allowance = 0;
            $bonus = 0;
            $overtime = 0;
            $deduction = 0;

            $grossSalary = $basicSalary + $allowance + $bonus + $overtime;

            /*
            |--------------------------------------------------------------------------
            | PAYE
            |--------------------------------------------------------------------------
            */

            if ($grossSalary <= 24000) {

                $paye = $grossSalary * 0.10;

            } elseif ($grossSalary <= 32333) {

                $paye = $grossSalary * 0.25;

            } else {

                $paye = $grossSalary * 0.30;
            }

            /*
            |--------------------------------------------------------------------------
            | NHIF
            |--------------------------------------------------------------------------
            */

            $nhif = 500;

            /*
            |--------------------------------------------------------------------------
            | NSSF
            |--------------------------------------------------------------------------
            */

            $nssf = 200;

            /*
            |--------------------------------------------------------------------------
            | Housing Levy
            |--------------------------------------------------------------------------
            */

            $housingLevy = $grossSalary * 0.015;

            /*
            |--------------------------------------------------------------------------
            | NET SALARY
            |--------------------------------------------------------------------------
            */

            $netSalary = $grossSalary
                - $paye
                - $nhif
                - $nssf
                - $housingLevy
                - $deduction;

            /*
            |--------------------------------------------------------------------------
            | INSERT PAYROLL
            |--------------------------------------------------------------------------
            */

            Payroll::create([

                'payroll_no' => 'PAY-' . date('Ym') . '-' . rand(1000, 9999),

                'employee_id' => $employee->id,

                'basic_salary' => $basicSalary,

                'designation' => $employee->designation,

                'bonus' => $bonus,

                'allowance' => $allowance,

                'overtime' => $overtime,

                'deduction' => $deduction,

                'gross_salary' => $grossSalary,

                'paye' => $paye,

                'nhif' => $nhif,

                'nssf' => $nssf,

                'housing_levy' => $housingLevy,

                'net_salary' => $netSalary,

                'department' => $employee->department,

                'staff_no' => $employee->staff_no,

                'payroll_month' => $month,

                'payment_date' => now(),

                'status' => 'pending',
            ]);
        }

        return response()->json([
            'success' => true,
            'message' => 'Payroll generated successfully'
        ]);
    }
    public function index()
    {
        $payrolls = Payroll::with('employee')->get();

        return response()->json([
            'status' => true,
            'data' => $payrolls
        ]);
    }

    /* =========================
       CREATE PAYROLL
    ========================= */

    public function store(Request $request)
    {

        $request->validate([

            'employee_id' => 'required',
            'payroll_month' => 'required'
        ]);

        $employee = Employee::findOrFail($request->employee_id);

        /*
        CALCULATIONS
        */

        $basic_salary = $employee->basic_salary;

        $bonus = $request->bonus ?? 0;

        $allowance = $request->allowance ?? 0;

        $overtime = $request->overtime ?? 0;

        $deduction = $request->deduction ?? 0;

        /*
        GROSS
        */

        $gross_salary =
            $basic_salary +
            $bonus +
            $allowance +
            $overtime;

        /*
        TAXES
        */

        $paye = ($gross_salary * 15) / 100;

        $nhif = ($gross_salary * 3) / 100;

        $nssf = 200;

        $housing_levy = ($gross_salary * 1.5) / 100;

        /*
        NET
        */

        $net_salary =
            $gross_salary -
            $paye -
            $nhif -
            $nssf -
            $housing_levy -
            $deduction;

        /*
        SAVE
        */

        $payroll = Payroll::create([

            'payroll_no' => 'PR-' . time(),

            'employee_id' => $employee->id,

            'employee_name' => $employee->name,

            'staff_no' => $employee->employee_no,

            'department' => $employee->department,

            'designation' => $employee->designation,

            'basic_salary' => $basic_salary,

            'bonus' => $bonus,

            'allowance' => $allowance,

            'overtime' => $overtime,

            'deduction' => $deduction,

            'paye' => $paye,

            'nhif' => $nhif,

            'nssf' => $nssf,

            'housing_levy' => $housing_levy,

            'gross_salary' => $gross_salary,

            'net_salary' => $net_salary,

            'status' => 'pending',

            'payroll_month' => $request->payroll_month,

            'payment_date' => now()
        ]);

        return response()->json([

            'status' => true,

            'message' => 'Payroll created successfully',

            'data' => $payroll
        ]);
    }

    public function downloadPayslip($id)
{
    $payroll = Payroll::with('employee')->findOrFail($id);

    $pdf = Pdf::loadView('pdf.payslip', compact('payroll'));

    return $pdf->download(
        'Payslip-' .
        $payroll->staff_no .
        '-' .
        $payroll->payroll_month .
        '.pdf'
    );
}

public function dashboardStats()
{
    $totalStaff = Employee::count();

    $teachingStaff = Employee::where('department', 'Academic')->count();

    $monthlyGross = Payroll::whereMonth('created_at', now()->month)
        ->sum('gross_salary');

    $lastPayroll = Payroll::latest()->first();

    return response()->json([
        'success' => true,
        'data' => [
            'total_staff' => $totalStaff,
            'teaching_staff' => $teachingStaff,
            'monthly_gross' => $monthlyGross,
            'last_payroll' => $lastPayroll?->created_at?->format('M d, Y') ?? '-'
        ]
    ]);
}
}