<?php

namespace App\Models;

use CodeIgniter\Model;

class ProvinciaModel extends Model
{
    protected $table            = 'PROVINCIA';
    protected $primaryKey       = 'IDPROVINCIA';
    protected $allowedFields = [
        'NOMBRE_PROVINCIA',
        'CAPITAL_PROVINCIA',
        'DESCRIPCION_PROVINCIA',
        'POBLACION_PROVINCIA',
        'SUPERFICIE_PROVINCIA',
        'LATITUD_PROVINCIA',
        'LONGITUD_PROVINCIA',
        'ID_REGION'
    ];
}
