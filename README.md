# 🚀 DevOps Automated Deployment

![DevOps](https://img.shields.io/badge/DevOps-Project-blue)
![Docker](https://img.shields.io/badge/Docker-Enabled-2496ED?logo=docker)
![CI/CD](https://img.shields.io/badge/CI%2FCD-GitHub%20Actions-2088FF?logo=github-actions)
![Monitoring](https://img.shields.io/badge/Monitoring-Prometheus-E6522C?logo=prometheus)

Sistema de deploy automatizado com Docker, CI/CD e monitoramento completo.

## 📋 Sobre o Projeto

Projeto DevOps completo que demonstra:

- ✅ Containerização com Docker
- ✅ Orquestração com Docker Compose
- ✅ Pipeline CI/CD com GitHub Actions
- ✅ Monitoramento com Prometheus + Grafana
- ✅ Automação completa de deploy

## 🛠️ Tecnologias

- **Docker** - Containerização
- **Docker Compose** - Orquestração local
- **Node.js** - Runtime da aplicação
- **Express** - Framework web
- **Prometheus** - Coleta de métricas
- **Grafana** - Visualização de dados
- **GitHub Actions** - CI/CD

## 🚀 Como Executar

### Pré-requisitos

- Docker 20.10+
- Docker Compose 2.0+

### Instalação

```bash
# Clone o repositório
git clone https://github.com/antunesfelipe/devops-automated-deployment.git
cd devops-automated-deployment

# Execute o setup automático
make setup

# Ou manualmente
./scripts/setup.sh
```

### Acesso

- **Aplicação:** http://localhost:3000
- **Prometheus:** http://localhost:9090
- **Grafana:** http://localhost:3001 (admin/admin)

## 📊 Comandos Úteis

```bash
make up          # Subir containers
make down        # Parar containers
make logs        # Ver logs
make health      # Verificar saúde
make clean       # Limpar tudo
```

## 🏗️ Arquitetura
┌─────────────┐      ┌──────────────┐      ┌──────────┐
│   App       │─────▶│  Prometheus  │─────▶│ Grafana  │
│  (Node.js)  │      │  (Métricas)  │      │ (Dashbrd)│
└─────────────┘      └──────────────┘      └──────────┘

## 🔄 Pipeline CI/CD

O projeto possui pipeline automatizado que:

1. ✅ Roda testes
2. ✅ Builda imagem Docker
3. ✅ Simula deploy
4. ✅ Valida health checks

## 📈 Monitoramento

Métricas disponíveis:

- Taxa de requisições (req/s)
- Latência (P95, P99)
- Uso de CPU e memória
- Status de saúde

## 📝 Licença

MIT License

## 👤 Autor

**Felipe Antunes**

- GitHub: [@antunesfelipe](https://github.com/antunesfelpe)
- LinkedIn: [felpe-antuness](https://linkedin.com/in/felipe-antuness)

---

⭐ Se este projeto te ajudou, deixe uma estrela!
