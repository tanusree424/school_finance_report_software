<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use App\Models\User;

class AuthController extends Controller
{
    /*
    |--------------------------------------------------------------------------
    | LOGIN API
    |--------------------------------------------------------------------------
    */

    public function login(Request $request)
    {
        /*
        |--------------------------------------------------------------------------
        | VALIDATION
        |--------------------------------------------------------------------------
        */

        $request->validate([
            'email' => 'required|email',
            'password' => 'required|min:6'
        ]);

        /*
        |--------------------------------------------------------------------------
        | FIND USER
        |--------------------------------------------------------------------------
        */

        $user = User::where('email', $request->email)->first();

        if (!$user) {

            return response()->json([
                'status' => false,
                'message' => 'Email not found'
            ], 404);
        }

        /*
        |--------------------------------------------------------------------------
        | PASSWORD CHECK
        |--------------------------------------------------------------------------
        */

        if (!Hash::check($request->password, $user->password)) {

            return response()->json([
                'status' => false,
                'message' => 'Wrong password'
            ], 401);
        }

        /*
        |--------------------------------------------------------------------------
        | SESSION CREATE
        |--------------------------------------------------------------------------
        */

 session()->flush();

session([
    'admin_id' => $user->id,
    'admin_name' => $user->name,
    'admin_email' => $user->email
]);

$request->session()->regenerate();
        /*
        |--------------------------------------------------------------------------
        | SUCCESS RESPONSE
        |--------------------------------------------------------------------------
        */

        return response()->json([
            'status' => true,
            'message' => 'Login successful',
            'redirect' => '/',
            'user' => [
                'id' => $user->id,
                'name' => $user->name,
                'email' => $user->email
            ]
        ]);
    }


     /*
    |--------------------------------------------------------------------------
    | Register API
    |--------------------------------------------------------------------------
    */
public function register(Request $request)
{
    /*
    |--------------------------------------------------------------------------
    | VALIDATION
    |--------------------------------------------------------------------------
    */

    $request->validate([

        'name' => 'required|string|max:255',

        'email' => 'required|email|unique:users,email',

        'password' => 'required|min:6|confirmed'

    ]);

    /*
    |--------------------------------------------------------------------------
    | CREATE USER
    |--------------------------------------------------------------------------
    */

    $user = User::create([

        'name' => $request->name,

        'email' => $request->email,

        'password' => bcrypt($request->password)

    ]);

    /*
    |--------------------------------------------------------------------------
    | CREATE SESSION
    |--------------------------------------------------------------------------
    */

    session([

        'admin_id' => $user->id,

        'admin_name' => $user->name,

        'admin_email' => $user->email

    ]);

    /*
    |--------------------------------------------------------------------------
    | SUCCESS RESPONSE
    |--------------------------------------------------------------------------
    */

    return response()->json([

        'status' => true,

        'message' => 'Registration successful',

        'redirect' => '/login',

        'user' => [

            'id' => $user->id,

            'name' => $user->name,

            'email' => $user->email

        ]

    ], 201);
}

    /*
    |--------------------------------------------------------------------------
    | LOGOUT API
    |--------------------------------------------------------------------------
    */

    public function logout()
    {
        session()->flush();

        return response()->json([
            'status' => true,
            'message' => 'Logout successful',
            'redirect' => '/'
        ]);
    }

    /*
    |--------------------------------------------------------------------------
    | CURRENT USER
    |--------------------------------------------------------------------------
    */

    public function currentUser()
    {
        if (!session()->has('admin_id')) {

            return response()->json([
                'status' => false,
                'message' => 'Unauthenticated'
            ], 401);
        }

        return response()->json([
            'status' => true,
            'user' => [
                'id' => session('admin_id'),
                'name' => session('admin_name'),
                'email' => session('admin_email')
            ]
        ]);
    }
}