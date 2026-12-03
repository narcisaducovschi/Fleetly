<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Vehiculo extends Model
{
    protected $table = 'vehiculos';

    public $timestamps = false;

    public function usuario() : BelongsTo {
        return $this->belongsTo(Usuario::class , 'usuario_id');
    }

    public function empresa(): BelongsTo
    {
        return $this->belongsTo(Empresa::class, 'empresa_id');
    }

    public function mantenimientos(): HasMany
    {
        return $this->hasMany(Mantenimiento::class, 'vehiculo_id');
    }

    public function repostajes(): HasMany
    {
        return $this->hasMany(Repostaje::class, 'vehiculo_id');
    }

    public function reportesDiarios(): HasMany
    {
        return $this->hasMany(ReporteDiario::class, 'vehiculo_id');
    }

    protected function casts(): array
    {
        return [
            'ruta' => 'array',
        ];
    }
}
