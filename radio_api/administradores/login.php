<?php

header("Content-Type: application/json");
//-----------------------------------------------
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");

include("../config/conexion.php");

$usuario = $_POST["usuario"]??"";
$password = $_POST["password"]??"";

$sql = "SELECT * FROM administradores
        WHERE usuario=?
        AND password=?
        AND estado=1";

$stmt = $conexion->prepare($sql);

$stmt->bind_param(
    "ss",
    $usuario,
    $password
);

$stmt->execute();

$resultado = $stmt->get_result();

if($resultado->num_rows>0){

    echo json_encode([
        "success"=>true
    ]);

}else{

    echo json_encode([
        "success"=>false
    ]);

}