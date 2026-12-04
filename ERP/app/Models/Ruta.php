<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;


class Ruta extends Model
{
    protected $table = 'rutas';

    protected function casts(): array
    {
        return [
            'fecha_planificada' => 'date',
            'geometria' => 'array',
        ];
    }

    public function usuario(): BelongsTo
    {
        return $this->belongsTo(Usuario::class, 'usuario_id');
    }

    public function paradas(): HasMany
    {
        return $this->hasMany(RutaParada::class, 'ruta_id')->orderBy('orden');
    }
}
