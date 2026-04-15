#!/bin/bash
set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

print_header() {
    echo -e "${BLUE}================================================${NC}"
    echo -e "${BLUE}  $1${NC}"
    echo -e "${BLUE}================================================${NC}"
}

print_success() {
    echo -e "${GREEN}✅ $1${NC}"
}

print_error() {
    echo -e "${RED}❌ $1${NC}"
}

check_command() {
    if command -v $1 &> /dev/null; then
        print_success "$1 está instalado"
        return 0
    else
        print_error "$1 NÃO está instalado"
        return 1
    fi
}

print_header "Verificando pré-requisitos"

PREREQUISITES_OK=true

if ! check_command docker; then
    print_error "Instale Docker: https://docs.docker.com/get-docker/"
    PREREQUISITES_OK=false
fi

if ! check_command docker-compose; then
    if docker compose version &> /dev/null; then
        print_success "docker compose está instalado"
        alias docker-compose='docker compose'
    else
        print_error "Instale Docker Compose"
        PREREQUISITES_OK=false
    fi
fi

if [ "$PREREQUISITES_OK" = false ]; then
    print_error "Instale as dependências necessárias"
    exit 1
fi

print_header "Verificando se Docker está rodando"

if docker ps &> /dev/null; then
    print_success "Docker está rodando"
else
    print_error "Docker não está rodando"
    exit 1
fi

print_header "Limpando containers antigos"

if docker-compose ps -q &> /dev/null; then
    print_success "Parando containers existentes..."
    docker-compose down -v
fi

print_header "Buildando imagens Docker"

docker-compose build --no-cache
print_success "Imagens criadas"

print_header "Subindo containers"

docker-compose up -d
print_success "Containers iniciados"

print_header "Aguardando serviços"

echo -n "Aguardando aplicação..."
timeout 60 bash -c 'until curl -s http://localhost:3000/health > /dev/null; do sleep 2; done' && print_success "OK" || print_error "TIMEOUT"

echo -n "Aguardando Prometheus..."
timeout 60 bash -c 'until curl -s http://localhost:9090/-/healthy > /dev/null; do sleep 2; done' && print_success "OK" || print_error "TIMEOUT"

echo -n "Aguardando Grafana..."
timeout 60 bash -c 'until curl -s http://localhost:3001/api/health > /dev/null; do sleep 2; done' && print_success "OK" || print_error "TIMEOUT"

print_header "Status dos Containers"
docker-compose ps

print_header "🎉 Setup concluído!"

echo ""
echo -e "${GREEN}📍 Acesse as aplicações:${NC}"
echo -e "  ${BLUE}🌐 Aplicação:${NC}     http://localhost:3000"
echo -e "  ${BLUE}📊 Prometheus:${NC}    http://localhost:9090"
echo -e "  ${BLUE}📈 Grafana:${NC}       http://localhost:3001"
echo ""
echo -e "${YELLOW}🔑 Credenciais Grafana:${NC}"
echo -e "  Usuário: ${GREEN}admin${NC}"
echo -e "  Senha:   ${GREEN}admin${NC}"
echo ""
