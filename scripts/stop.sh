#!/bin/bash

# Script para detener CloudBeaver

echo "🛑 Deteniendo CloudBeaver..."

# Detener el servicio
docker-compose down

# Verificar el estado
if [ $? -eq 0 ]; then
    echo "✅ CloudBeaver detenido correctamente"
else
    echo "❌ Error al detener CloudBeaver"
    exit 1
fi
