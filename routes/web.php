<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\Api\AuthController as ApiAuthController;

/*
|--------------------------------------------------------------------------
| AUTH PAGES
|--------------------------------------------------------------------------
*/

Route::get('/login', [AuthController::class, 'login'])
    ->name('login');

Route::get('/register', [AuthController::class, 'register'])
    ->name('register');

/*
|--------------------------------------------------------------------------
| API AUTH ROUTES
|--------------------------------------------------------------------------
| Using web.php because session authentication is required
|--------------------------------------------------------------------------
*/

Route::prefix('api')->group(function () {

    Route::post('/login', [ApiAuthController::class, 'login']);

    Route::post('/register', [ApiAuthController::class, 'register']);

    Route::post('/logout', [ApiAuthController::class, 'logout'])->middleware('authcheck');

    Route::get('/current-user', [ApiAuthController::class, 'currentUser'])
        ->middleware('authcheck');

});

/*
|--------------------------------------------------------------------------
| PROTECTED ROUTES
|--------------------------------------------------------------------------
*/

Route::get('/', function () {

    return view('dashboard.index');

})->middleware('authcheck');


