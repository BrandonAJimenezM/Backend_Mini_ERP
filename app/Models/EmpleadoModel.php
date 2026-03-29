<?php

namespace App\Models;

use CodeIgniter\Model;

class EmpleadoModel extends Model
{
    protected $table = 'EMPLEADO';
    protected $primaryKey = 'CODIGO';
    protected $allowedFields = [
        'CODIGO',
        'IDPROVINCIAEMPLEADO',
        'CEDULA',
        'FECHA_INGRESO',
        'CARGO',
        'DEPARTAMENTO',
        'SUELDO',
        'JORNADA',
        'OBSERVACIONES',
        'ESTADO'
    ];

    public function getEmpleados($limit = 20, $search = null)
    {
        $builder = $this->db->table('EMPLEADO e');

        $builder->select('
            e.CODIGO,
            p.NOMBRE,
            p.APELLIDO,
            p.EMAIL,
            e.CARGO,
            e.DEPARTAMENTO,
            e.SUELDO,
            e.ESTADO,
            pr.NOMBRE_PROVINCIA
        ');

        $builder->join('PERSONA p', 'p.CEDULA = e.CEDULA');
        $builder->join('PROVINCIA pr', 'pr.IDPROVINCIA = e.IDPROVINCIAEMPLEADO');

        if ($search) {
            $builder->groupStart()
                ->like('p.NOMBRE', $search)
                ->orLike('e.CODIGO', $search)
                ->groupEnd();
        }

        $builder->limit($limit);

        return $builder->get()->getResult();

    }

    public function getReporte()
    {
        return $this->db->table('EMPLEADO e')
            ->select('
            e.CODIGO,
            p.CEDULA,
            CONCAT(p.NOMBRE, " ", p.APELLIDO) AS NOMBRE_COMPLETO,
            p.EMAIL,
            e.CARGO,
            e.DEPARTAMENTO,
            e.SUELDO,
            e.JORNADA,
            e.ESTADO,
            pr.NOMBRE_PROVINCIA
        ')
            ->join('PERSONA p', 'p.CEDULA = e.CEDULA')
            ->join('PROVINCIA pr', 'pr.IDPROVINCIA = e.IDPROVINCIAEMPLEADO')
            ->get()
            ->getResult();
    }

    public function getEmpleadoByCodigo($codigo)
    {
        return $this->db->table('EMPLEADO e')
            ->select('
            e.CODIGO,
            p.CEDULA,
            p.NOMBRE,
            p.APELLIDO,
            p.EMAIL,
            p.IDPROVINCIA,
            e.IDPROVINCIAEMPLEADO,
            e.FECHA_INGRESO,
            e.CARGO,
            e.DEPARTAMENTO,
            e.SUELDO,
            e.JORNADA,
            e.ESTADO
        ')
            ->join('PERSONA p', 'p.CEDULA = e.CEDULA')
            ->where('e.CODIGO', $codigo)
            ->get()
            ->getRow();
    }

}
