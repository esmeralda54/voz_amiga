<?php

header("Content-Type: application/json");

include("../config/conexion.php");

if (!isset($_FILES["audio"])) {
    echo json_encode([
        "success" => false,
        "mensaje" => "No se recibió ningún archivo"
    ]);
    exit;
}

if (!isset($_POST["titulo"])) {
    echo json_encode([
        "success" => false,
        "mensaje" => "No se recibió el título"
    ]);
    exit;
}

$titulo = trim($_POST["titulo"]);
$archivo = $_FILES["audio"];

if ($titulo == "") {
    echo json_encode([
        "success" => false,
        "mensaje" => "El título es obligatorio"
    ]);
    exit;
}

/*
|--------------------------------------------------------------------------
| Validar archivo
|--------------------------------------------------------------------------
*/

if ($archivo["error"] !== UPLOAD_ERR_OK) {
    echo json_encode([
        "success" => false,
        "mensaje" => "Error al recibir el archivo"
    ]);
    exit;
}

$extension = strtolower(
    pathinfo($archivo["name"], PATHINFO_EXTENSION)
);

$extensionesPermitidas = [
    "mp3",
    "wav",
    "ogg",
    "m4a"
];

if (!in_array($extension, $extensionesPermitidas)) {
    echo json_encode([
        "success" => false,
        "mensaje" => "Formato de audio no permitido"
    ]);
    exit;
}

/*
|--------------------------------------------------------------------------
| Carpeta donde se guardan los audios
|--------------------------------------------------------------------------
*/

$carpeta = "../uploads/audios/";

if (!file_exists($carpeta)) {
    mkdir($carpeta, 0777, true);
}

/*
|--------------------------------------------------------------------------
| Nombre único del archivo
|--------------------------------------------------------------------------
*/

$nombreArchivo =
    time() . "_" .
    uniqid() . "." .
    $extension;

$ruta = $carpeta . $nombreArchivo;

/*
|--------------------------------------------------------------------------
| Mover archivo
|--------------------------------------------------------------------------
*/

if (!move_uploaded_file(
    $archivo["tmp_name"],
    $ruta
)) {

    echo json_encode([
        "success" => false,
        "mensaje" => "No se pudo guardar el archivo"
    ]);

    exit;
}

/*
|--------------------------------------------------------------------------
| Guardar en MySQL
|--------------------------------------------------------------------------
*/

$sql = "INSERT INTO audios
        (titulo, archivo, activo)
        VALUES (?, ?, 0)";

$stmt = $conexion->prepare($sql);

$stmt->bind_param(
    "ss",
    $titulo,
    $nombreArchivo
);

if (!$stmt->execute()) {

    // Si MySQL falla, eliminamos el archivo
    if (file_exists($ruta)) {
        unlink($ruta);
    }

    echo json_encode([
        "success" => false,
        "mensaje" => "No se pudo guardar el audio en MySQL"
    ]);

    exit;
}

/*
|--------------------------------------------------------------------------
| Mantener máximo 10 audios
|--------------------------------------------------------------------------
*/

$sql = "SELECT id, archivo
        FROM audios
        WHERE activo = 0
        ORDER BY fechaSubida ASC";

$resultado = $conexion->query($sql);

$inactivos = [];

while ($fila = $resultado->fetch_assoc()) {
    $inactivos[] = $fila;
}

/*
| Si existen más de 9 audios inactivos,
| eliminamos los más antiguos hasta dejar
| como máximo 10 audios en total.
*/

while (true) {

    $resultadoTotal =
        $conexion->query(
            "SELECT COUNT(*) AS total FROM audios"
        );

    $filaTotal =
        $resultadoTotal->fetch_assoc();

    $total = intval($filaTotal["total"]);

    if ($total <= 10) {
        break;
    }

    /*
    | Buscar el audio inactivo más antiguo
    */

    $sql = "SELECT id, archivo
            FROM audios
            WHERE activo = 0
            ORDER BY fechaSubida ASC
            LIMIT 1";

    $resultado =
        $conexion->query($sql);

    if ($resultado->num_rows == 0) {
        break;
    }

    $antiguo =
        $resultado->fetch_assoc();

    $idEliminar =
        intval($antiguo["id"]);

    $archivoEliminar =
        $antiguo["archivo"];

    /*
    | Eliminar registro
    */

    $sql = "DELETE FROM audios
            WHERE id = ?";

    $stmtEliminar =
        $conexion->prepare($sql);

    $stmtEliminar->bind_param(
        "i",
        $idEliminar
    );

    $stmtEliminar->execute();

    /*
    | Eliminar archivo físico
    */

    $rutaEliminar =
        $carpeta . $archivoEliminar;

    if (file_exists($rutaEliminar)) {
        unlink($rutaEliminar);
    }
}

/*
|--------------------------------------------------------------------------
| Respuesta
|--------------------------------------------------------------------------
*/

echo json_encode([
    "success" => true,
    "mensaje" => "Audio subido correctamente"
]);