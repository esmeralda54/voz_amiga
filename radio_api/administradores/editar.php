<?php

header("Content-Type: application/json");

include("../config/conexion.php");

$id = $_POST["id"];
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

$sql = "UPDATE administradores SET
nombre=?,
segundoNombre=?,
apellidoPaterno=?,
apellidoMaterno=?,
ci=?,
telefono=?,
correo=?,
cargo=?,
usuario=?,
password=?,
estado=?
WHERE id=?";

$stmt = $conexion->prepare($sql);

$stmt->bind_param(
    "ssssssssssii",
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
    $estado,
    $id
);

if ($stmt->execute()) {

    echo json_encode([
        "success" => true,
        "mensaje" => "Administrador actualizado"
    ]);

} else {

    echo json_encode([
        "success" => false,
        "mensaje" => "Error al actualizar"
    ]);

}