<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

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

    protected function casts(): array
    {
        return [
            'ruta' => 'array',
        ];
    }
}
