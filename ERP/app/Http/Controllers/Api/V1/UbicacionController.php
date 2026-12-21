<?php

namespace App\Http\Controllers\Api\V1;

use App\Http\Controllers\Controller;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class UbicacionController extends Controller
{
    public function show(Request $request): JsonResponse
    {
        $usuario = $request->user();

        $ubicacion = DB::table('ubicaciones_repartidores')
            ->where('empresa_id', $usuario->empresa_id)
            ->where('usuario_id', $usuario->id)
            ->first();

        if ($ubicacion === null) {
            return response()->json([
                'message' => 'No hay una ubicación registrada.',
            ], 404);
        }

        return response()->json([
            'data' => $ubicacion,
        ]);
    }

    public function update(Request $request): JsonResponse
    {
        $usuario = $request->user();

        $datos = $request->validate([
            'latitud' => ['required', 'numeric', 'between:-90,90'],
            'longitud' => ['required', 'numeric', 'between:-180,180'],
            'registrada_en' => ['required', 'date'],
        ]);

        DB::table('ubicaciones_repartidores')->updateOrInsert(
            [
                'empresa_id' => $usuario->empresa_id,
                'usuario_id' => $usuario->id,
            ],
            [
                'latitud' => $datos['latitud'],
                'longitud' => $datos['longitud'],
                'registrada_en' => $datos['registrada_en'],
            ],
        );

        $ubicacion = DB::table('ubicaciones_repartidores')
            ->where('empresa_id', $usuario->empresa_id)
            ->where('usuario_id', $usuario->id)
            ->first();

        return response()->json([
            'data' => $ubicacion,
        ]);
    }
}