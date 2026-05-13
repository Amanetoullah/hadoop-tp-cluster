#!/bin/bash
# Exercice 5 : Nettoyage du Cluster

echo "=========================================================="
echo "Arrêt et Maintenance"
echo "=========================================================="

echo "Arrêt en cours des conteneurs Docker (docker-compose stop)..."
docker-compose stop

echo ""
echo "=== WARNING ==="
echo "La commande suivante supprimerait l'environnement avec toutes ses données (volumes) :"
echo "docker-compose down -v"
echo ""
echo "Si vous voulez nettoyer complètement le TP et supprimer le réseau et les données, relancez cette ligne."
