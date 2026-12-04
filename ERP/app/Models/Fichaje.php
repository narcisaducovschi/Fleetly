<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;


class Fichaje extends Model
{
    protected $table = 'fichajes';
    public $timestamps = false;

    protected function casts(): array
    {
        return [
            'hora_entrada' => 'datetime',
            'hora_salida' => 'datetime',
        ];
    }

    public function usuario(): BelongsTo
    {
        return $this->belongsTo(Usuario::class, 'usuario_id');
    }
}
