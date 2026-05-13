#!/bin/bash
# Exercice 1 : Analyse et Lancement

echo "=========================================================="
echo "Démarrage du cluster Hadoop via docker-compose..."
echo "=========================================================="
docker-compose up -d

echo ""
echo "Vérification de l'état des conteneurs (attente de 5 secondes) :"
sleep 5
docker-compose ps

echo ""
echo "Rappel : Le Namenode sera 'healthy' quand il sera prêt."
echo "URL d'accès Web du NameNode: http://localhost:9870"
