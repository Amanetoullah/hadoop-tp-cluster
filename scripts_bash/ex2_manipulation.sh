#!/bin/bash
# Exercice 2 : Ingestion et Consultation

echo "=========================================================="
echo "Manipulation de Données (HDFS Shell)"
echo "=========================================================="

echo "[1/4] Création du répertoire cible sur HDFS :"
docker exec namenode hdfs dfs -mkdir -p /tphdfs/data

echo ""
echo "[2/4] Chargement du dataset nyctrip.csv :"
docker exec namenode hdfs dfs -put /tp/data/nyctrip.csv /tphdfs/data/

echo ""
echo "[3/4] Vérification du facteur de réplication par défaut :"
docker exec namenode hdfs dfs -stat "%r" /tphdfs/data/nyctrip.csv

echo ""
echo "[4/4] Modification et attente de la réplication à 2 (-w) :"
docker exec namenode hdfs dfs -setrep -w 2 /tphdfs/data/nyctrip.csv
