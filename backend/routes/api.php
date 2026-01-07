<?php

use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Api\UserController;

Route::get('/user', function (Request $request) {
    return $request->user();
})->middleware('auth:sanctum');

// API Resource Routes
// GET /api/users
// Just index, show, store, update, destroy. No create method and edit method.
Route::apiResource('/users', UserController::class);
