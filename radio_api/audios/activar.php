<?php

header("Content-Type: application/json");

include("../config/conexion.php");

if (!isset($_POST["id"])) {
    echo json_encode([
        "success" => false,
        "mensaje" => "No se recibió el ID"
    ]);
    exit;
}

$id = $_POST["id"];

/*
    Primero desactivamos todos los audios.
*/
$sql = "UPDATE audios SET activo = 0";

if (!$conexion->query($sql)) {
    echo json_encode([
        "success" => false,
        "mensaje" => "No se pudieron desactivar los audios"
    ]);
    exit;
}

/*
    Ahora activamos solamente el seleccionado.
*/
$sql = "UPDATE audios
        SET activo = 1
        WHERE id = ?";

$stmt = $conexion->prepare($sql);

$stmt->bind_param("i", $id);

$stmt->execute();

if ($stmt->affected_rows > 0) {

    echo json_encode([
        "success" => true,
        "mensaje" => "Audio activado correctamente"
    ]);

} else {

    echo json_encode([
        "success" => false,
        "mensaje" => "No se encontró el audio"
    ]);
}