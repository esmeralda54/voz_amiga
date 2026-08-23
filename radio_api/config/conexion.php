<?php

$conexion = new mysqli(
    "localhost",
    "root",
    "",
    "radio_educativa"
);

if ($conexion->connect_error) {
    die("Error de conexión");
}

$conexion->set_charset("utf8");