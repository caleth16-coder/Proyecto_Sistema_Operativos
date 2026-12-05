#!/bin/bash
# Script de respaldo - Proyecto Sistemas Operativos

FECHA=$(date +%Y-%m-%d_%H-%M)
CARPETA="respaldo_$FECHA"

echo "Creando respaldo..."
mkdir -p $CARPETA

# Respaldo de archivos importantes
cp -r /home/$(whoami)/Documentos $CARPETA/ 2>/dev/null
cp -r /home/$(whoami)/Escritorio $CARPETA/ 2>/dev/null

# Respaldo de base de datos (si existe MySQL)
mysqldump -u root -p --all-databases > $CARPETA/base_datos.sql 2>/dev/null

echo "Respaldo guardado en: $CARPETA"
ls -lh $CARPETA

# Permisos de seguridad
chmod 700 $CARPETA
echo "Permisos aplicados: solo el dueño puede ver el respaldo"
