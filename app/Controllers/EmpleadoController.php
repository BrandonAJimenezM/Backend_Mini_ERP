<?php

namespace App\Controllers;

use CodeIgniter\RESTful\ResourceController;

class EmpleadoController extends ResourceController
{
    protected $modelName = 'App\Models\EmpleadoModel';
    protected $format = 'json';

    public function index()
    {
        $search = $this->request->getGet('search');

        $data = $this->model->getEmpleados(20, $search);

        return $this->respond($data);
    }

    public function create()
    {
        $db = \Config\Database::connect();
        $db->transStart();

        $request = $this->request->getJSON(true);

        $personaModel = new \App\Models\PersonaModel();

        $personaModel->insert([
            'CEDULA' => $request['CEDULA'],
            'IDPROVINCIA' => $request['IDPROVINCIA'],
            'NOMBRE' => $request['NOMBRE'],
            'APELLIDO' => $request['APELLIDO'],
            'EMAIL' => $request['EMAIL'],
            'OBSERVACIONES' => $request['OBSERVACIONES'],
            'IMAGEN'=>$request['IMAGEN']
        ]);

        $this->model->insert([
            'CODIGO' => $request['CODIGO'],
            'IDPROVINCIAEMPLEADO' => $request['IDPROVINCIAEMPLEADO'],
            'CEDULA' => $request['CEDULA'],
            'FECHA_INGRESO' => $request['FECHA_INGRESO'],
            'CARGO' => $request['CARGO'],
            'DEPARTAMENTO' => $request['DEPARTAMENTO'],
            'SUELDO' => $request['SUELDO'],
            'JORNADA' => $request['JORNADA'],
            'ESTADO' => $request['ESTADO'],
            'OBSERVACIONES' => $request['OBSERVACIONESEMPLEADO']
        ]);

        $db->transComplete();

        if ($db->transStatus() === false) {
            return $this->respondCreated(['msg' => 'Error en transacción']);
        }
        return $this->respondCreated(['msg' => 'Empleado creado']);
    }

    public function reporte()
    {
        $data = $this->model->getReporte();
        return $this->respond($data);
    }

    public function update($codigo = null)
    {
        $db = \Config\Database::connect();
        $db->transStart();

        $request = $this->request->getJSON(true);

        $empleadoModel = new \App\Models\EmpleadoModel();
        $personaModel = new \App\Models\PersonaModel();

        $empleado = $empleadoModel->find($codigo);

        if (!$empleado) {
            return $this->failNotFound('Empleado no encontrado');
        }

        $cedula = $empleado['CEDULA'];

        $personaModel->update($cedula, [
            'IDPROVINCIA' => $request['IDPROVINCIA'],
            'NOMBRE' => $request['NOMBRE'],
            'APELLIDO' => $request['APELLIDO'],
            'EMAIL' => $request['EMAIL'],
            'OBSERVACIONES' => $request['OBSERVACIONES'] ?? null
        ]);

        $empleadoModel->update($codigo, [
            'IDPROVINCIAEMPLEADO' => $request['IDPROVINCIAEMPLEADO'],
            'FECHA_INGRESO' => $request['FECHA_INGRESO'],
            'CARGO' => $request['CARGO'],
            'DEPARTAMENTO' => $request['DEPARTAMENTO'],
            'SUELDO' => $request['SUELDO'],
            'JORNADA' => $request['JORNADA'],
            'ESTADO' => $request['ESTADO'],
            'OBSERVACIONES' => $request['OBSERVACIONES'] ?? null
        ]);

        $db->transComplete();

        if ($db->transStatus() === false) {
            return $this->fail('Error al actualizar');
        }

        return $this->respond([
            'msg' => 'Empleado actualizado correctamente'
        ]);
    }

    public function show($codigo = null)
    {
        $data = $this->model->getEmpleadoByCodigo($codigo);

        if (!$data) {
            return $this->failNotFound('Empleado no encontrado');
        }

        return $this->respond($data);
    }

}
