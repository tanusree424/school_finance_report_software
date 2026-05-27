<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Employee;
use Illuminate\Http\Request;

class EmployeeController extends Controller
{

    /* =========================
       EMPLOYEE LIST
    ========================= */

    public function index()
    {
        $employees = Employee::latest()->get();

        return response()->json([
            'status' => true,
            'data' => $employees
        ]);
    }

    /* =========================
       STORE EMPLOYEE
    ========================= */

    public function store(Request $request)
    {

        $request->validate([

            'employee_no' => 'required|unique:employees',
            'first_name' => 'required',
            'last_name' => 'required',
            'basic_salary' => 'required|numeric'
        ]);

        $employee = Employee::create([

            'employee_no' => $request->employee_no,
            'first_name' => $request->first_name,
            'last_name' => $request->last_name,
            'designation' => $request->designation,
            'department' => $request->department,
            'phone' => $request->phone,
            'email' => $request->email,
            'basic_salary' => $request->basic_salary,
            'bank_account_no' => $request->bank_account_no,
            'bank_name' => $request->bank_name,
            'joining_date' => $request->date_joined,
            'gender' => $request->gender,
            'status' => $request->status ?? 'active'
        ]);

        return response()->json([
            'status' => true,
            'message' => 'Employee added successfully',
            'data' => $employee
        ]);
    }
}