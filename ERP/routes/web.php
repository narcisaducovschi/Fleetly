<?php

use App\Http\Controllers\Api\V1\FichajeController;
use Illuminate\Support\Facades\Route;

Route::inertia('/', 'welcome')->name('home');

Route::middleware(['auth', 'verified'])->group(function () {
    Route::inertia('dashboard', 'dashboard')->name('dashboard');
});

// Fichajes 
Route::get('/api/v1/fichajes', [FichajeController::class, 'index'])
    ->middleware('auth')
    ->name('api.v1.fichajes.index');

Route::post('/api/v1/fichajes/entrada', [FichajeController::class, 'entrada'])
    ->middleware('auth')
    ->name('api.v1.fichajes.entrada');

Route::post('/api/v1/fichajes/salida', [FichajeController::class, 'salida'])
    ->middleware('auth')
    ->name('api.v1.fichajes.salida');


require __DIR__.'/settings.php';


