# Booklore Docker Management Commands

# Default recipe - show available commands
default:
    @just --list

# Development environment commands
dev-up:
    @echo "🚀 Starting Booklore in development mode..."
    ENVIRONMENT=.dev docker compose up -d

dev-down:
    @echo "🛑 Stopping Booklore development environment..."
    ENVIRONMENT=.dev docker compose down

dev-logs:
    @echo "📋 Showing development logs..."
    ENVIRONMENT=.dev docker compose logs -f

dev-restart:
    @echo "🔄 Restarting Booklore development environment..."
    ENVIRONMENT=.dev docker compose restart

# Production environment commands
prod-up:
    @echo "🚀 Starting Booklore in production mode..."
    ENVIRONMENT=.prod docker compose up -d

prod-down:
    @echo "🛑 Stopping Booklore production environment..."
    ENVIRONMENT=.prod docker compose down

prod-logs:
    @echo "📋 Showing production logs..."
    ENVIRONMENT=.prod docker compose logs -f

prod-restart:
    @echo "🔄 Restarting Booklore production environment..."
    ENVIRONMENT=.prod docker compose restart

# Setup commands
setup:
    @echo "📁 Creating necessary directories..."
    mkdir -p data books bookdrop mariadb-config
    @echo "✅ Directories created successfully!"

# Database management
db-backup:
    @echo "💾 Creating database backup..."
    docker exec booklore-mariadb mariadb-dump -u root -p booklore > backup_$(date +%Y%m%d_%H%M%S).sql
    @echo "✅ Database backup completed!"

db-shell:
    @echo "🐚 Opening MariaDB shell..."
    docker exec -it booklore-mariadb mariadb -u booklore -p booklore

# Maintenance commands
clean:
    @echo "🧹 Cleaning up unused Docker resources..."
    docker system prune -f
    docker volume prune -f

update:
    @echo "⬆️ Updating Booklore images..."
    docker compose pull
    @echo "✅ Images updated! Run 'just dev-restart' or 'just prod-restart' to apply changes."

# Status and monitoring
status:
    @echo "📊 Booklore container status:"
    docker compose ps

health:
    @echo "🏥 Health check status:"
    docker inspect --format="{{{{.State.Health.Status}}}}" booklore-mariadb || echo "MariaDB health check not available"

# Security commands
generate-passwords:
    @echo "🔐 Generating secure passwords for production:"
    @echo "Root password: $(openssl rand -base64 32)"
    @echo "User password: $(openssl rand -base64 32)"
    @echo ""
    @echo "⚠️  Please update .envs/prod/.mariadb and .envs/prod/.booklore with these passwords!"

# Quick access
open:
    @echo "🌐 Opening Booklore in browser..."
    open http://localhost:6060
