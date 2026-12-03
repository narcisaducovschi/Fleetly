<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class Incidencia extends Model
{
    protected $table = 'incidencia';
    public $timestamps = false;

    public function reporteDiario(): BelongsTo
    {
        return $this->belongsTo(ReporteDiario::class, 'reporte_diario_id');
    }

}
