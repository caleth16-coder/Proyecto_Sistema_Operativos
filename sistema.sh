#!/bin/bash
# Proyecto Sistemas Operativos - Caleth Duran
# Respaldo, permisos, base de datos y servidor web en Ubuntu

echo "=== SISTEMA OPERATIVO ==="
echo "Fecha: $(date)"
echo "Usuario: $(whoami)"
echo ""

echo "1. RESPALDO"
mkdir -p respaldo
cp -r /home/$(whoami)/Documentos respaldo/ 2>/dev/null
echo "Respaldo creado en carpeta respaldo"
echo ""

echo "2. PERMISOS"
chmod 755 sistema.sh
ls -l sistema.sh
echo ""

echo "3. BASE DE DATOS"
echo "Verificando MySQL..."
systemctl status mysql 2>/dev/null || echo "MySQL no instalado o no activo"
echo ""

echo "4. SERVIDOR WEB"
echo "Verificando Apache..."
systemctl status apache2 2>/dev/null || echo "Apache no instalado o no activo"
echo ""
echo "Proceso terminado."
