<?php

header("Content-Type: application/json");

include("../config/conexion.php");

$nombre = $_POST["nombre"];
$segundoNombre = $_POST["segundoNombre"];
$apellidoPaterno = $_POST["apellidoPaterno"];
$apellidoMaterno = $_POST["apellidoMaterno"];
$ci = $_POST["ci"];
$telefono = $_POST["telefono"];
$correo = $_POST["correo"];
$cargo = $_POST["cargo"];
$usuario = $_POST["usuario"];
$password = $_POST["password"];
$estado = $_POST["estado"];

// Verificar si ya existe el usuario
$verificar = $conexion->prepare(
    "SELECT id FROM administradores WHERE usuario=?"
);

$verificar->bind_param("s", $usuario);
$verificar->execute();

$resultado = $verificar->get_result();

if ($resultado->num_rows > 0) {

    echo json_encode([
        "success" => false,
        "mensaje" => "El usuario ya existe"
    ]);

    exit;
}

// Insertar administrador
$sql = "INSERT INTO administradores
(
nombre,
segundoNombre,
apellidoPaterno,
apellidoMaterno,
ci,
telefono,
correo,
cargo,
usuario,
password,
estado
)
VALUES
(?,?,?,?,?,?,?,?,?,?,?)";

$stmt = $conexion->prepare($sql);

$stmt->bind_param(
    "ssssssssssi",
    $nombre,
    $segundoNombre,
    $apellidoPaterno,
    $apellidoMaterno,
    $ci,
    $telefono,
    $correo,
    $cargo,
    $usuario,
    $password,
    $estado
);

if ($stmt->execute()) {

    echo json_encode([
        "success" => true,
        "mensaje" => "Administrador registrado"
    ]);

} else {

    echo json_encode([
        "success" => false,
        "mensaje" => "Error al registrar"
    ]);

}