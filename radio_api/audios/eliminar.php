<?php

header("Content-Type: application/json");

include("../config/conexion.php");

if (!isset($_POST["id"])) {
    echo json_encode([
        "success" => false,
        "mensaje" => "No se recibió el ID del audio"
    ]);
    exit;
}

$id = intval($_POST["id"]);

// Buscar el archivo antes de eliminar el registro
$sql = "SELECT archivo FROM audios WHERE id = ?";

$stmt = $conexion->prepare($sql);
$stmt->bind_param("i", $id);
$stmt->execute();

$resultado = $stmt->get_result();

if ($resultado->num_rows == 0) {
    echo json_encode([
        "success" => false,
        "mensaje" => "Audio no encontrado"
    ]);
    exit;
}

$audio = $resultado->fetch_assoc();

$nombreArchivo = $audio["archivo"];

// Eliminar registro de MySQL
$sql = "DELETE FROM audios WHERE id = ?";

$stmt = $conexion->prepare($sql);
$stmt->bind_param("i", $id);

if (!$stmt->execute()) {
    echo json_encode([
        "success" => false,
        "mensaje" => "No se pudo eliminar el audio"
    ]);
    exit;
}

// Eliminar archivo físico
$rutaArchivo = "../uploads/audios/" . $nombreArchivo;

if (file_exists($rutaArchivo)) {
    unlink($rutaArchivo);
}

echo json_encode([
    "success" => true,
    "mensaje" => "Audio eliminado correctamente"
]);