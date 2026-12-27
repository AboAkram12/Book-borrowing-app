<?php

use App\Http\Controllers\Api\AuthController;
use App\Http\Controllers\Api\BookController;
use Illuminate\Support\Facades\Route;

Route::prefix('auth')->group(function () {
    Route::post('/register', [AuthController::class, 'register']);
    Route::post('/login', [AuthController::class, 'login']);

    Route::middleware('auth:sanctum')->group(function () {
        Route::patch('/locale', [AuthController::class, 'updateLocale']);
        Route::post('/logout', [AuthController::class, 'logout']);
    });
});

Route::middleware('auth:sanctum')->group(function () {
    Route::get('/categories/{categoryId}/books', [BookController::class, 'availableByCategory']);

    Route::middleware('role:owner')->group(function () {
        Route::post('/books', [BookController::class, 'store']);
    });
});
