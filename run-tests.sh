#!/bin/bash

echo "========================================"
echo "  Projet Hibernate - Tests avec Docker"
echo "========================================"
echo

echo "1. Construction et execution des tests..."
docker-compose up --build

echo
echo "2. Nettoyage des conteneurs..."
docker-compose down

echo
echo "Tests terminés!"

