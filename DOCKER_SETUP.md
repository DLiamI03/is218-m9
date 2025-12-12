# Docker Installation and Setup Guide

## 🐳 Installing Docker Desktop on macOS

Docker is not currently installed on your system. Follow these steps to install it:

### Step 1: Download Docker Desktop

1. Visit the Docker Desktop download page:
   - **For Intel Mac**: https://desktop.docker.com/mac/main/amd64/Docker.dmg
   - **For Apple Silicon (M1/M2/M3)**: https://desktop.docker.com/mac/main/arm64/Docker.dmg

2. Or download from the official site: https://www.docker.com/products/docker-desktop/

### Step 2: Install Docker Desktop

1. Open the downloaded `.dmg` file
2. Drag the Docker icon to the Applications folder
3. Open Docker from your Applications folder
4. You may need to provide your password to complete installation
5. Wait for Docker to start (you'll see the Docker whale icon in your menu bar)

### Step 3: Verify Installation

Open a new terminal and run:
```bash
docker --version
docker compose version
```

You should see version information for both commands.

### Step 4: Return to Project Setup

Once Docker is installed and running:

1. Navigate to the project directory:
   ```bash
   cd /Users/liam/Documents/IS218
   ```

2. Build and start the services:
   ```bash
   docker compose up --build
   ```

3. Wait for all services to start (this may take a few minutes the first time)

4. You should see output indicating:
   - Building web service
   - PostgreSQL database ready
   - pgAdmin started
   - FastAPI application startup complete

### Step 5: Access the Services

Once running, you can access:
- **FastAPI**: http://localhost:8000
- **FastAPI Docs**: http://localhost:8000/docs
- **pgAdmin**: http://localhost:5050

## 🔧 Troubleshooting Docker Installation

### Issue: "Docker.app can't be opened because Apple cannot check it"
**Solution**: 
1. Go to System Preferences → Security & Privacy
2. Click "Open Anyway" for Docker
3. Restart Docker Desktop

### Issue: Docker daemon not running
**Solution**: 
1. Make sure Docker Desktop app is running (check menu bar for whale icon)
2. Wait a few moments for Docker to fully start
3. Try the docker commands again

### Issue: Permission denied
**Solution**: 
1. Make sure your user is in the docker group (usually automatic on Mac)
2. Restart your terminal
3. If issues persist, restart Docker Desktop

## 📋 What Docker Does for This Project

Docker provides:
1. **Consistent Environment**: Everyone runs the exact same setup
2. **Isolation**: Database and services don't interfere with your system
3. **Easy Cleanup**: Remove everything with `docker compose down -v`
4. **No Manual Setup**: No need to install PostgreSQL, pgAdmin, or Python packages locally

## 🚀 Quick Start After Installation

```bash
# Navigate to project
cd /Users/liam/Documents/IS218

# Start everything (first time or after changes)
docker compose up --build

# Start everything (subsequent times)
docker compose up

# Run in background (detached mode)
docker compose up -d

# Stop everything
docker compose down

# Stop and remove all data (fresh start)
docker compose down -v

# View logs
docker compose logs

# View specific service logs
docker compose logs web
docker compose logs db
docker compose logs pgadmin
```

## ✅ Installation Complete Checklist

- [ ] Docker Desktop downloaded
- [ ] Docker Desktop installed
- [ ] Docker Desktop is running (whale icon in menu bar)
- [ ] `docker --version` works in terminal
- [ ] `docker compose version` works in terminal
- [ ] Ready to run project with `docker compose up --build`

## 📚 Additional Docker Resources

- [Docker Desktop for Mac Documentation](https://docs.docker.com/desktop/install/mac-install/)
- [Docker Compose Documentation](https://docs.docker.com/compose/)
- [Docker Getting Started Tutorial](https://docs.docker.com/get-started/)

---

**Once Docker is installed, return to the main README.md for project-specific instructions.**
