<?php

header("Content-Type: application/json");

include("../config/conexion.php");

$sql = "SELECT id, titulo, archivo
        FROM audios
        WHERE activo = 1
        LIMIT 1";

$resultado = $conexion->query($sql);

if (!$resultado) {
    echo json_encode([
        "success" => false,
        "mensaje" => "Error en la consulta"
    ]);
    exit;
}

if ($resultado->num_rows > 0) {

    $audio = $resultado->fetch_assoc();

    echo json_encode([
        "success" => true,
        "audio" => $audio
    ]);

} else {

    echo json_encode([
        "success" => false,
        "mensaje" => "No hay ningún audio activo"
    ]);
}