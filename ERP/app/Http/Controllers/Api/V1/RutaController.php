<?php

namespace App\Http\Controllers\Api\V1;

use App\Http\Controllers\Controller;
use App\Http\Resources\Api\V1\RutaResource;
use App\Models\Ruta;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\AnonymousResourceCollection;

class RutaController extends Controller
{
    public function index(Request $request): AnonymousResourceCollection
    {
        $rutas = $this->rutasDelUsuario($request)
            ->orderByDesc('fecha_planificada')
            ->orderByDesc('id')
            ->paginate(20);

        return RutaResource::collection($rutas);
    }

    public function show(Request $request, int $id): RutaResource
    {
        $ruta = $this->rutasDelUsuario($request)
            ->with('paradas')
            ->findOrFail($id);

        return new RutaResource($ruta);
    }

    private function rutasDelUsuario(Request $request): Builder
    {
        $usuario = $request->user();

        return Ruta::query()
            ->where('empresa_id', $usuario->empresa_id)
            ->where('usuario_id', $usuario->id);
    }
}