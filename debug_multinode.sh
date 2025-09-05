#!/bin/bash

echo "=== DIAGNÓSTICO DE PROBLEMAS MULTI-NODO ==="
echo ""

# 1. Verificar que el ejecutable existe y se puede ejecutar
echo "1. Verificando ejecutable..."
if [ ! -f "./pso" ]; then
    echo "ERROR: El ejecutable ./pso no existe"
    exit 1
fi

# 2. Verificar permisos
echo "2. Verificando permisos..."
ls -la ./pso

# 3. Verificar que MPI está funcionando
echo ""
echo "3. Verificando MPI..."
mpirun --version
echo ""

# 4. Probar con un solo nodo primero
echo "4. Probando con un solo nodo..."
mpirun -np 1 ./pso -r 1 -nP 10 -nI 5 -nH 2 -WSC 0
if [ $? -eq 0 ]; then
    echo "✓ Ejecución con un nodo exitosa"
else
    echo "✗ Error en ejecución con un nodo"
    exit 1
fi

echo ""

# 5. Probar con dos nodos en localhost
echo "5. Probando con dos nodos en localhost..."
mpirun -np 2 --host localhost,localhost ./pso -r 1 -nP 10 -nI 5 -nH 2 -WSC 0
if [ $? -eq 0 ]; then
    echo "✓ Ejecución con dos nodos exitosa"
else
    echo "✗ Error en ejecución con dos nodos"
fi

echo ""

# 6. Verificar memoria disponible
echo "6. Verificando memoria disponible..."
free -h
echo ""

# 7. Verificar que los archivos de datos existen
echo "7. Verificando archivos de datos..."
if [ -f "data/dataset.txt" ]; then
    echo "✓ Archivo dataset.txt encontrado"
else
    echo "✗ Archivo dataset.txt no encontrado"
fi

echo ""
echo "=== FIN DEL DIAGNÓSTICO ==="

