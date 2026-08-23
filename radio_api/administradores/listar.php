<?php

header("Content-Type: application/json");

include("../config/conexion.php");

$sql = "SELECT * FROM administradores ORDER BY id DESC";

$resultado = $conexion->query($sql);

$administradores = [];

while($fila = $resultado->fetch_assoc()){

    $administradores[] = [
        "id" => $fila["id"],
        "nombre" => $fila["nombre"],
        "segundoNombre" => $fila["segundoNombre"],
        "apellidoPaterno" => $fila["apellidoPaterno"],
        "apellidoMaterno" => $fila["apellidoMaterno"],
        "ci" => $fila["ci"],
        "telefono" => $fila["telefono"],
        "correo" => $fila["correo"],
        "cargo" => $fila["cargo"],
        "usuario" => $fila["usuario"],
        "password" => $fila["password"],
        "estado" => $fila["estado"] == 1
    ];

}

echo json_encode([
    "success" => true,
    "administradores" => $administradores
]);