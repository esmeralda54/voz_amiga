<?php

header("Content-Type: application/json");

include("../config/conexion.php");

$id = $_POST["id"];

$sql = "DELETE FROM administradores WHERE id=?";

$stmt = $conexion->prepare($sql);

$stmt->bind_param("i", $id);

if($stmt->execute()){

    echo json_encode([
        "success"=>true,
        "mensaje"=>"Administrador eliminado"
    ]);

}else{

    echo json_encode([
        "success"=>false,
        "mensaje"=>"No se pudo eliminar"
    ]);

}