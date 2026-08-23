<?php

header("Content-Type: application/json");

include("../config/conexion.php");

$sql = "SELECT * FROM audios ORDER BY fechaSubida DESC";

$resultado = $conexion->query($sql);

$audios = [];

while ($fila = $resultado->fetch_assoc()) {

    $audios[] = [
        "id" => $fila["id"],
        "titulo" => $fila["titulo"],
        "archivo" => $fila["archivo"],
        "activo" => (bool)$fila["activo"],
        "fechaSubida" => $fila["fechaSubida"]
    ];
}

echo json_encode([
    "success" => true,
    "audios" => $audios
]);