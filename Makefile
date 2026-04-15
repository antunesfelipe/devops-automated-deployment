.PHONY: help setup up down restart logs build clean test health

GREEN  := \033[0;32m
YELLOW := \033[1;33m
NC     := \033[0m

help:
	@echo "$(GREEN)╔════════════════════════════════════╗$(NC)"
	@echo "$(GREEN)║   DevOps - Comandos Disponíveis   ║$(NC)"
	@echo "$(GREEN)╚════════════════════════════════════╝$(NC)"
	@echo ""
	@echo "$(YELLOW)Comandos:$(NC)"
	@echo "  $(GREEN)make setup$(NC)   - Configurar ambiente"
	@echo "  $(GREEN)make up$(NC)      - Subir containers"
	@echo "  $(GREEN)make down$(NC)    - Parar containers"
	@echo "  $(GREEN)make logs$(NC)    - Ver logs"
	@echo "  $(GREEN)make health$(NC)  - Verificar saúde"
	@echo "  $(GREEN)make clean$(NC)   - Limpar tudo"
	@echo ""

setup:
	@chmod +x scripts/*.sh
	@./scripts/setup.sh

up:
	@docker-compose up -d
	@echo "$(GREEN)✅ Containers iniciados!$(NC)"

down:
	@docker-compose down
	@echo "$(GREEN)✅ Containers parados!$(NC)"

restart:
	@docker-compose restart
	@echo "$(GREEN)✅ Containers reiniciados!$(NC)"

logs:
	@docker-compose logs -f

build:
	@docker-compose build --no-cache
	@echo "$(GREEN)✅ Build concluído!$(NC)"

clean:
	@docker-compose down -v
	@echo "$(GREEN)✅ Limpeza concluída!$(NC)"

test:
	@cd app && npm test

health:
	@./scripts/health-check.sh
