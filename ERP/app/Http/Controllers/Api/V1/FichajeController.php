<?php

namespace App\Http\Controllers\Api\V1;

use App\Http\Controllers\Controller;
use App\Http\Resources\Api\V1\FichajeResource;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\AnonymousResourceCollection;
use App\Models\Fichaje;
use App\Models\Usuario;
use Illuminate\Http\JsonResponse;
use Illuminate\Support\Facades\DB;

class FichajeController extends Controller
{
    public function index(Request $request): AnonymousResourceCollection
    {
        $usuario = $request->user();

        $fichajes = $usuario->fichajes()
            ->where('empresa_id', $usuario->empresa_id)
            ->orderByDesc('hora_entrada')
            ->orderByDesc('id')
            ->paginate(20);

        return FichajeResource::collection($fichajes);
    }

    public function entrada(Request $request): JsonResponse
    {
        $usuario = $request->user();

        $fichaje = DB::transaction(function () use ($usuario): Fichaje {
            Usuario::query()->lockForUpdate()->findOrFail($usuario->id);

            $tieneFichajeAbierto = $usuario->fichajes()
                ->where('empresa_id', $usuario->empresa_id)
                ->whereNull('hora_salida')
                ->exists();

            abort_if($tieneFichajeAbierto, 409, 'Ya tienes un fichaje abierto.');

            $fichaje = new Fichaje;
            $fichaje->empresa_id = $usuario->empresa_id;
            $fichaje->hora_entrada = now();

            $usuario->fichajes()->save($fichaje);

            return $fichaje;
        });

        return FichajeResource::make($fichaje)->response()->setStatusCode(201);
    }

    public function salida(Request $request): JsonResponse
    {
        $usuario = $request->user();

        $fichaje = DB::transaction(function () use ($usuario): Fichaje {
            Usuario::query()->lockForUpdate()->findOrFail($usuario->id);

            $fichaje = $usuario->fichajes()
                ->where('empresa_id', $usuario->empresa_id)
                ->whereNull('hora_salida')
                ->orderByDesc('hora_entrada')
                ->orderByDesc('id')
                ->first();

            abort_if($fichaje === null, 409, 'No tienes ningún fichaje abierto.');

            $fichaje->hora_salida = now();
            $fichaje->saveOrFail();

            return $fichaje;
        });

        return FichajeResource::make($fichaje)->response();
    }
}
