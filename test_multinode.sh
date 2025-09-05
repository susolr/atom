#!/bin/bash

echo "=== PRUEBA DE EJECUCIÓN MULTI-NODO ==="
echo ""

# Compilar el proyecto
echo "1. Compilando el proyecto..."
make -j N_FEATURES=3600
if [ $? -ne 0 ]; then
    echo "ERROR: Fallo en la compilación"
    exit 1
fi
echo "✓ Compilación exitosa"
echo ""

# Crear directorio de resultados
DIR="test_multinode_results"
rm -rf $DIR && mkdir $DIR

# Probar con diferentes configuraciones
echo "2. Probando diferentes configuraciones..."

# Configuración 1: 2 nodos, pocas partículas
echo "   Configuración 1: 2 nodos, 10 partículas, 5 iteraciones"
mpirun -np 2 --host localhost,localhost ./pso -r 1 -nP 10 -nI 5 -nH 2 -WSC 0 > $DIR/test_2nodes_10particles.txt 2>&1
if [ $? -eq 0 ]; then
    echo "   ✓ Configuración 1 exitosa"
else
    echo "   ✗ Configuración 1 falló"
    echo "   Revisar log: $DIR/test_2nodes_10particles.txt"
fi

# Configuración 2: 3 nodos, más partículas
echo "   Configuración 2: 3 nodos, 30 partículas, 5 iteraciones"
mpirun -np 3 --host localhost,localhost,localhost ./pso -r 1 -nP 30 -nI 5 -nH 2 -WSC 0 > $DIR/test_3nodes_30particles.txt 2>&1
if [ $? -eq 0 ]; then
    echo "   ✓ Configuración 2 exitosa"
else
    echo "   ✗ Configuración 2 falló"
    echo "   Revisar log: $DIR/test_3nodes_30particles.txt"
fi

# Configuración 3: 4 nodos, aún más partículas
echo "   Configuración 3: 4 nodos, 60 partículas, 5 iteraciones"
mpirun -np 4 --host localhost,localhost,localhost,localhost ./pso -r 1 -nP 60 -nI 5 -nH 2 -WSC 0 > $DIR/test_4nodes_60particles.txt 2>&1
if [ $? -eq 0 ]; then
    echo "   ✓ Configuración 3 exitosa"
else
    echo "   ✗ Configuración 3 falló"
    echo "   Revisar log: $DIR/test_4nodes_60particles.txt"
fi

echo ""
echo "3. Resumen de resultados:"
echo "   - Logs guardados en: $DIR/"
echo "   - Revisar archivos .txt para detalles de errores"
echo ""

# Mostrar últimos logs si hay errores
echo "4. Últimas líneas de logs (si hay errores):"
for file in $DIR/*.txt; do
    if [ -f "$file" ]; then
        echo "   === $file ==="
        tail -10 "$file"
        echo ""
    fi
done

echo "=== FIN DE PRUEBAS ==="

