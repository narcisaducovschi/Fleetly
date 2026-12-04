<?php

namespace App\Http\Controllers\Api\V1;

use App\Http\Controllers\Controller;
use App\Http\Resources\Api\V1\FichajeResource;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\AnonymousResourceCollection;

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
}
