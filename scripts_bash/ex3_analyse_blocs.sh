#!/bin/bash
# Exercice 3 : Analyse des Blocs

echo "=========================================================="
echo "Analyse des Blocs et Diagnostic FSCK"
echo "=========================================================="

echo "Lancement du diagnostic HDFS :"
docker exec namenode hdfs fsck /tphdfs/data/nyctrip.csv -files -blocks -locations

echo ""
echo "Démonstration - Tolérance aux pannes : Arrêt du datanode1"
docker stop datanode1

echo ""
echo "Vérification de la disponibilité du fichier (il DOIT toujours s'afficher) :"
docker exec namenode hdfs dfs -cat /tphdfs/data/nyctrip.csv | head
