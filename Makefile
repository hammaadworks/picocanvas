# Configuration
BACKEND_PORT = 5152
FRONTEND_PORT = 5151

# Colors for "cool" output
CYAN  = \033[0;36m
GREEN = \033[0;32m
BLUE  = \033[0;34m
NC    = \033[0m # No Color

.PHONY: help setup dev backend-start frontend-start test clean

help:
	@echo "$(CYAN)PicoCanvas Development Commands:$(NC)"
	@echo "  $(GREEN)make setup$(NC)          Install dependencies for both FE and BE"
	@echo "  $(GREEN)make dev$(NC)            Start both servers simultaneously"
	@echo "  $(GREEN)make test$(NC)           Run all tests"
	@echo "  $(GREEN)make clean$(NC)          Remove pycache and build artifacts"

setup:
	@echo "$(BLUE)Installing backend dependencies...$(NC)"
	@cd backend && pip install -r requirements.txt
	@echo "$(BLUE)Installing frontend dependencies...$(NC)"
	@cd frontend && pnpm install
	@echo "$(GREEN)Setup complete!$(NC)"

dev:
	@echo "$(CYAN)🚀 Starting PicoCanvas in development mode...$(NC)"
	@echo "$(BLUE)Backend:  http://localhost:$(BACKEND_PORT)$(NC)"
	@echo "$(BLUE)Frontend: http://localhost:$(FRONTEND_PORT)$(NC)"
	@make -j 2 backend-start frontend-start

backend-start:
	@cd backend && uvicorn main:app --reload --port $(BACKEND_PORT)

frontend-start:
	@cd frontend && pnpm dev --port $(FRONTEND_PORT)

test:
	@echo "$(BLUE)Running backend tests...$(NC)"
	@cd backend && pytest
	@echo "$(BLUE)Running frontend tests...$(NC)"
	@cd frontend && pnpm test

clean:
	@echo "$(BLUE)Cleaning up...$(NC)"
	@find . -type d -name "__pycache__" -exec rm -rf {} +
	@rm -rf frontend/dist
	@echo "$(GREEN)Cleanup complete!$(NC)"
