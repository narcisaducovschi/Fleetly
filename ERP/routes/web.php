<?php

use App\Http\Controllers\Api\V1\FichajeController;
use Illuminate\Support\Facades\Route;

Route::inertia('/', 'welcome')->name('home');

Route::middleware(['auth', 'verified'])->group(function () {
    Route::inertia('dashboard', 'dashboard')->name('dashboard');
});

Route::get('/api/v1/fichajes', [FichajeController::class, 'index'])
    ->middleware('auth')
    ->name('api.v1.fichajes.index');

require __DIR__.'/settings.php';
