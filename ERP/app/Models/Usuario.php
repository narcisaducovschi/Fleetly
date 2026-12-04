<?php

namespace App\Models;

use Illuminate\Contracts\Auth\MustVerifyEmail;
use Illuminate\Database\Eloquent\Attributes\Fillable;
use Illuminate\Database\Eloquent\Attributes\Hidden;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasOne;
use Illuminate\Database\Eloquent\Relations\HasMany;


#[Fillable(['email', 'password', 'rol'])]
#[Hidden(['password', 'remember_token'])]
class Usuario extends Authenticatable implements MustVerifyEmail
{
    use HasFactory, Notifiable;

    protected $table = 'usuarios';

    protected function casts(): array
    {
        return [
            'email_verified_at' => 'datetime',
            'password' => 'hashed',
        ];
    }

    public function empresa(): BelongsTo
    {
    return $this->belongsTo(Empresa::class, 'empresa_id');
    }

    public function vehiculo(): HasOne
    {
        return $this->hasOne(Vehiculo::class, 'usuario_id');
    }

    public function fichajes(): HasMany
    {
        return $this->hasMany(Fichaje::class, 'usuario_id');
    }
}