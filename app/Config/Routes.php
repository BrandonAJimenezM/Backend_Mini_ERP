<?php

use CodeIgniter\Router\RouteCollection;

/**
 * @var RouteCollection $routes
 */
$routes->group('api', function($routes) {
    $routes->get('empleados', 'EmpleadoController::index');
    $routes->post('empleados', 'EmpleadoController::create');
    $routes->get('empleados/reporte', 'EmpleadoController::reporte');
    $routes->put('empleados/(:any)', 'EmpleadoController::update/$1');
    $routes->get('empleados/show/(:any)', 'EmpleadoController::show/$1');
});
