#!/bin/bash
set -e

GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m'

echo "================================================"
echo "         🏥 VERIFICAÇÃO DE SAÚDE"
echo "================================================"
echo ""

echo -n "Verificando aplicação (localhost:3000)... "
if curl -s -f http://localhost:3000/health > /dev/null 2>&1; then
    echo -e "${GREEN}OK${NC}"
else
    echo -e "${RED}FALHOU${NC}"
fi

echo ""

echo -n "Verificando Prometheus (localhost:9090)... "
if curl -s -f http://localhost:9090/-/healthy > /dev/null 2>&1; then
    echo -e "${GREEN}OK${NC}"
else
    echo -e "${RED}FALHOU${NC}"
fi

echo ""

echo -n "Verificando Grafana (localhost:3001)... "
if curl -s -f http://localhost:3001/api/health > /dev/null 2>&1; then
    echo -e "${GREEN}OK${NC}"
else
    echo -e "${RED}FALHOU${NC}"
fi

echo ""
echo "================================================"
echo "         📦 STATUS DOS CONTAINERS"
echo "================================================"
docker-compose ps
echo ""
