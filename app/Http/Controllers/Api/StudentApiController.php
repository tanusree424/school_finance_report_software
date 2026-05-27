<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Student;
use App\Models\Grade;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class StudentApiController extends Controller
{
    /**
     * Display all students
     */
    public function index()
    {
        $students = Student::with('guardians')->latest()->get();

    return response()->json([
        'status' => true,
        'data' => $students
    ]);
    }
public function getGrades()
{
    $grades = Grade::get();

    return response()->json($grades);
}
    /**
     * Store new student
     */
   public function store(Request $request)
{
    $request->validate([
        'first_name' => 'required',
        'last_name' => 'required',
        'grade_id' => 'required',
        'admission_no' => 'required'
    ]);

    DB::beginTransaction();

    try {

        $student = Student::create([
            'first_name' => $request->first_name,
            'last_name' => $request->last_name,
            'grade_id' => $request->grade_id,
            'boarding_status' => $request->boarding_status,
            'admission_no' => $request->admission_no,
        ]);

        if ($request->guardians) {
            foreach ($request->guardians as $g) {
                $student->guardians()->create([
                    'name' => $g['guardian_name'],
                    'phone' => $g['guardian_phone'],
                    'email' => $g['guardian_email'],
                ]);
            }
        }

        DB::commit();

        return response()->json([
            'status' => true,
            'message' => 'Student Created Successfully',
            'data' => $student->load('guardians')
        ]);

    } catch (\Exception $e) {
        DB::rollback();

        return response()->json([
            'status' => false,
            'message' => $e->getMessage()
        ], 500);
    }
}

    /**
     * Show single student
     */
    public function show(string $id)
    {
        $student = Student::find($id);

        if (!$student) {
            return response()->json([
                'status' => false,
                'message' => 'Student Not Found'
            ], 404);
        }

        return response()->json([
            'status' => true,
            'data' => $student
        ], 200);
    }

    /**
     * Update student
     */
    public function update(Request $request, string $id)
    {
        $student = Student::find($id);

        if (!$student) {
            return response()->json([
                'status' => false,
                'message' => 'Student Not Found'
            ], 404);
        }

        $request->validate([
            'name' => 'required',
            'class' => 'required',
        ]);

        $student->update([
            'name' => $request->name,
            'admission_no' => $request->admission_no,
            'class' => $request->class,
            'guardian_name' => $request->guardian_name,
            'phone' => $request->phone,
            'boarding_status' => $request->boarding_status,
        ]);

        return response()->json([
            'status' => true,
            'message' => 'Student Updated Successfully',
            'data' => $student
        ], 200);
    }

    /**
     * Delete student
     */
    public function destroy(string $id)
    {
        $student = Student::find($id);

        if (!$student) {
            return response()->json([
                'status' => false,
                'message' => 'Student Not Found'
            ], 404);
        }

        $student->delete();

        return response()->json([
            'status' => true,
            'message' => 'Student Deleted Successfully'
        ], 200);
    }
}