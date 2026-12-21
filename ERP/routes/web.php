<?php

use App\Http\Controllers\Api\V1\FichajeController;
use App\Http\Controllers\Api\V1\RutaController;
use App\Http\Controllers\Api\V1\UbicacionController;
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

Route::middleware('auth')->prefix('api/v1')->name('api.v1.')->group(function () {
    // Rutas
    Route::get('rutas', [RutaController::class, 'index'])->name('rutas.index');
    Route::get('rutas/{id}', [RutaController::class, 'show'])
        ->whereNumber('id')
        ->name('rutas.show');
    // Ubicación
    Route::get('ubicacion', [UbicacionController::class, 'show'])
        ->name('ubicacion.show');

    Route::put('ubicacion', [UbicacionController::class, 'update'])
        ->name('ubicacion.update');

});



require __DIR__.'/settings.php';


