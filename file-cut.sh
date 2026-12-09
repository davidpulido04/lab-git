#!/bin/bash

echo "Script para cortar los archivos fastq"

fichero=$1

echo "Número de lineas del fichero "

lineas=$(wc -l < $fichero)

echo
echo "Número de líneas de $fichero : $lineas"

corte=$((lineas/11))
echo

echo "Número de líneas que se conservan: $corte"

head -n $corte $fichero > $fichero.tmp

mv $fichero.tmp $fichero
