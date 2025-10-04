#!/bin/bash

# Script para iniciar CloudBeaver

echo "🚀 Iniciando CloudBeaver..."

# Verificar si existe .env, si no copiar de .env.example
if [ ! -f .env ]; then
    echo "⚠️  No se encontró archivo .env, copiando desde .env.example"
    cp .env.example .env
    echo "✏️  Recuerda editar el archivo .env con tus credenciales antes de usar en producción"
fi

# Levantar el servicio
docker-compose up -d

# Verificar el estado
if [ $? -eq 0 ]; then
    echo "✅ CloudBeaver iniciado correctamente"
    echo "🌐 Accede a: http://localhost:8978"
    echo ""
    echo "Ver logs: docker-compose logs -f"
else
    echo "❌ Error al iniciar CloudBeaver"
    exit 1
fi
