# 📚 Booklore - Self-Hosted Library System

A personal, self-hosted library system to manage, read, and sync books seamlessly across all your devices.

## 🚀 Quick Start

### Prerequisites
- Docker & Docker Compose
- Just (command runner) - `brew install just` on macOS

### Setup
1. **Create directories:**
   ```bash
   just setup
   ```

2. **Start development environment:**
   ```bash
   just dev-up
   ```

3. **Access Booklore:**
   Open http://localhost:6060 in your browser

## 🔧 Environment Configuration

### Development Environment
- Uses simple passwords for easy testing
- Swagger UI enabled for API exploration
- Environment files: `.envs/.dev/`

### Production Environment
- **⚠️ IMPORTANT:** Update passwords in `.envs/.prod/` before deploying!
- Swagger UI disabled for security
- Production files are gitignored for security

Generate secure passwords:
```bash
just generate-passwords
```

## 📁 Directory Structure

```
booklore/
├── .envs/
│   ├── .dev/          # Development environment variables
│   │   ├── .booklore  # Booklore app config
│   │   └── .mariadb   # Database config
│   └── .prod/         # Production environment variables (gitignored)
│       ├── .booklore  # Secure Booklore app config
│       └── .mariadb   # Secure database config
├── data/              # Booklore app data (gitignored)
├── books/             # Your book library (gitignored)
├── bookdrop/          # Drop books here for auto-import (gitignored)
├── mariadb-config/    # Database configuration (gitignored)
├── compose.yaml       # Docker Compose configuration
├── justfile           # Command shortcuts
└── README.md          # This file
```

## 🛠️ Available Commands

### Development
- `just dev-up` - Start development environment
- `just dev-down` - Stop development environment
- `just dev-logs` - View development logs
- `just dev-restart` - Restart development environment

### Production
- `just prod-up` - Start production environment
- `just prod-down` - Stop production environment
- `just prod-logs` - View production logs
- `just prod-restart` - Restart production environment

### Maintenance
- `just status` - Show container status
- `just health` - Check health status
- `just update` - Update Docker images
- `just clean` - Clean unused Docker resources

### Database
- `just db-backup` - Create database backup
- `just db-shell` - Open MariaDB shell

### Utilities
- `just setup` - Create necessary directories
- `just open` - Open Booklore in browser
- `just generate-passwords` - Generate secure passwords

## 🔐 Security Notes

1. **Production Passwords:** Always update the placeholder passwords in `.envs/prod/` before deploying to production
2. **File Permissions:** Production environment files are automatically gitignored
3. **Network Security:** Services communicate through an isolated Docker network
4. **Data Persistence:** Database data is stored in a named Docker volume

## 📖 Features

- 📚 Support for PDF, EPUB, and CBZ formats
- 👥 Multi-user support with individual preferences
- 📖 Integrated online reader with progress sync
- 🔍 Automatic metadata fetching from Amazon and Goodreads
- 🔄 Sync with KOReader and compatible apps
- 📱 Fully responsive web interface
- 🔐 Self-hosted with robust authentication
- 📂 BookDrop folder for automatic imports

## 🆘 Troubleshooting

1. **Port conflicts:** If port 6060 is in use, modify the port mapping in `compose.yaml`
2. **Permission issues:** Ensure PUID/PGID match your user ID (`id -u` and `id -g`)
3. **Database connection:** Check that passwords match between Booklore and MariaDB env files
4. **Storage space:** Ensure adequate disk space for books and database

## 📚 Documentation

- [Official Booklore Documentation](https://booklore-app.github.io/booklore-docs/)
- [Docker Hub](https://hub.docker.com/r/booklore/booklore-app)
- [GitHub Repository](https://github.com/booklore-app/booklore)
