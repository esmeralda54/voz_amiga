<?php

header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");
header("Content-Type: application/json");

include("../config/conexion.php");

$nombre = $_POST["nombre"] ?? "";
$telefono = $_POST["telefono"] ?? "";
$parentesco = $_POST["parentesco"] ?? "";
$correo = $_POST["correo"] ?? "";

if ($nombre === "" || $telefono === "" || $parentesco === "") {
    echo json_encode([
        "success" => false,
        "mensaje" => "Complete los campos obligatorios"
    ]);
    exit;
}

$sql = "INSERT INTO contactos_familiares (nombre, telefono, parentesco, correo)
        VALUES (?, ?, ?, ?)";

$stmt = $conexion->prepare($sql);

$stmt->bind_param(
    "ssss",
    $nombre,
    $telefono,
    $parentesco,
    $correo
);

if ($stmt->execute()) {
    echo json_encode([
        "success" => true
    ]);
} else {
    echo json_encode([
        "success" => false,
        "mensaje" => "Error al guardar el contacto"
    ]);
}