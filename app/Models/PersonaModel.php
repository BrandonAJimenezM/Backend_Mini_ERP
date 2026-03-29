<?php

namespace App\Models;

use CodeIgniter\Model;

class PersonaModel extends Model
{
    protected $table            = 'PERSONA';
    protected $primaryKey       = 'CEDULA';
    protected $allowedFields = [
        'CEDULA',
        'IDPROVINCIA',
        'NOMBRE',
        'APELLIDO',
        'EMAIL',
        'OBSERVACIONES',
        'IMAGEN'
    ];

}
