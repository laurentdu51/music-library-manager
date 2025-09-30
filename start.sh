#!/bin/bash

echo "🎵 Démarrage de Music Library Manager..."

# Vérifier si Docker est installé
if ! command -v docker &> /dev/null; then
    echo "❌ Docker n'est pas installé. Installez Docker d'abord."
    exit 1
fi

# Vérifier si docker-compose est installé
if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose n'est pas installé."
    exit 1
fi

# Construire et démarrer
docker-compose up -d --build

echo "✅ Application démarrée !"
echo "🌐 Accédez à l'interface : http://localhost:5000"
echo "📊 Pour voir les logs : docker-compose logs -f"
echo "🛑 Pour arrêter : docker-compose down"
