<?php

namespace App\Http\Resources\Api\V1;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

class RutaResource extends JsonResource
{
    /**
     * Transform the resource into an array.
     *
     * @return array<string, mixed>
     */
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            'nombre' => $this->nombre,
            'fecha_planificada' => $this->fecha_planificada->toDateString(),
            'estado' => $this->estado,
            'geometria' => $this->geometria,
            'paradas' => $this->whenLoaded('paradas', fn () => $this->paradas
                ->map(fn ($parada) => $parada->only([
                    'id', 'orden', 'direccion', 'latitud', 'longitud',
                ]))),
        ];
    }
}
