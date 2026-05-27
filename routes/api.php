<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Api\StudentApiController;
use App\Http\Controllers\Api\IncomeController;
use App\Http\Controllers\Api\ExpenseController;
use App\Http\Controllers\Api\EmployeeController;
use App\Http\Controllers\Api\PayrollController;
use App\Http\Controllers\Api\ReportController;

/*
|--------------------------------------------------------------------------
| Custom Income Routes FIRST
|--------------------------------------------------------------------------
*/

Route::get('/incomes/today', [IncomeController::class, 'todayIncome']);
Route::post('/incomes/{id}/void', [IncomeController::class, 'voidIncome']);
Route::get('/suppliers', [ExpenseController::class, 'allSuppliers']);
Route::post('/payroll/run', [PayrollController::class, 'runPayroll']);
Route::get(
    '/payrolls/{id}/payslip',
    [PayrollController::class, 'downloadPayslip']
);
Route::get('/hr/dashboard-stats', [PayrollController::class, 'dashboardStats']);
Route::get('/reports/summary', [ReportController::class, 'summary']);

Route::get('/reports/income', [ReportController::class, 'incomeReport']);

Route::get('/reports/expense', [ReportController::class, 'expenseReport']);

Route::get('/reports/payroll', [ReportController::class, 'payrollReport']);

Route::get('/reports/financial', [ReportController::class, 'financialReport']);
Route::get('/reports/fee/export', [ReportController::class, 'exportFee']);
Route::get('/reports/expense/export', [ReportController::class, 'exportExpense']);
Route::get('/reports/income-expense/export', [ReportController::class, 'exportIncomeExpense']);
Route::get('/reports/payroll/export', [ReportController::class, 'exportPayroll']);
Route::get(
    '/dashboard/stats',
    [ReportController::class, 'dashboardStats']
);
/*
|--------------------------------------------------------------------------
| Student Routes
|--------------------------------------------------------------------------
*/

Route::apiResource('students', StudentApiController::class);

/*
|--------------------------------------------------------------------------
| Income Routes
|--------------------------------------------------------------------------
*/

Route::apiResource('incomes', IncomeController::class);
Route::apiResource('expenses', ExpenseController::class);
Route::apiResource('employees', EmployeeController::class);
Route::apiResource('payrolls', PayrollController::class);
/*
|--------------------------------------------------------------------------
| Other Routes
|--------------------------------------------------------------------------
*/

Route::get('/grades', [StudentApiController::class, 'getGrades']);