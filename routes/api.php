<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\API\AuthController;
use App\Http\Controllers\API\StockEntryController;

// Public
Route::post('/login', [AuthController::class, 'login']);

// Protected
Route::middleware('auth:api')->group(function () {
    Route::post('/logout', [AuthController::class, 'logout']);
    Route::get('/me', [AuthController::class, 'me']);

    // Stock entries
    Route::get('/stock-entries', [StockEntryController::class,'index']); // Tabulator server paging
    Route::post('/stock-entries', [StockEntryController::class,'store']); // bulk insert
    Route::delete('/stock-entries/{id}', [StockEntryController::class,'destroy']);

    // Stores list (for dropdown)
    Route::get('/stores', function() {
        return \App\Models\Store::all();
    });
});
