#!/bin/bash

# Docker Desktop Installation Helper for macOS
# Run this after installing Docker Desktop to verify everything works

echo "🐳 Docker Desktop Installation Verification"
echo "============================================"
echo ""

# Check system architecture
echo "1️⃣  Detecting Mac architecture..."
ARCH=$(uname -m)
if [ "$ARCH" = "arm64" ]; then
    echo "   ✅ Apple Silicon (M1/M2/M3) detected"
    echo "   📥 Download: https://desktop.docker.com/mac/main/arm64/Docker.dmg"
elif [ "$ARCH" = "x86_64" ]; then
    echo "   ✅ Intel Mac detected"
    echo "   📥 Download: https://desktop.docker.com/mac/main/amd64/Docker.dmg"
else
    echo "   ⚠️  Unknown architecture: $ARCH"
fi
echo ""

# Check if Docker is installed
echo "2️⃣  Checking if Docker is installed..."
if command -v docker &> /dev/null; then
    DOCKER_VERSION=$(docker --version)
    echo "   ✅ Docker is installed: $DOCKER_VERSION"
else
    echo "   ❌ Docker is NOT installed yet"
    echo ""
    echo "   📝 Installation Steps:"
    echo "   1. Download Docker Desktop from the link above"
    echo "   2. Open the .dmg file"
    echo "   3. Drag Docker to Applications folder"
    echo "   4. Open Docker from Applications"
    echo "   5. Follow the setup wizard"
    echo "   6. Wait for Docker to start (whale icon in menu bar)"
    echo "   7. Run this script again to verify"
    exit 1
fi
echo ""

# Check if Docker Compose is available
echo "3️⃣  Checking Docker Compose..."
if docker compose version &> /dev/null; then
    COMPOSE_VERSION=$(docker compose version --short)
    echo "   ✅ Docker Compose is available: v$COMPOSE_VERSION"
else
    echo "   ❌ Docker Compose is NOT available"
    echo "   → Please update Docker Desktop to the latest version"
    exit 1
fi
echo ""

# Check if Docker daemon is running
echo "4️⃣  Checking if Docker is running..."
if docker info &> /dev/null 2>&1; then
    echo "   ✅ Docker daemon is running"
else
    echo "   ❌ Docker daemon is NOT running"
    echo "   → Open Docker Desktop from Applications"
    echo "   → Look for the whale icon in your menu bar"
    exit 1
fi
echo ""

# Check project files
echo "5️⃣  Verifying project files..."
if [ ! -f "docker-compose.yml" ]; then
    echo "   ❌ docker-compose.yml not found"
    echo "   → Make sure you're in /Users/liam/Documents/IS218"
    exit 1
fi
echo "   ✅ docker-compose.yml found"

if [ ! -f "Dockerfile" ]; then
    echo "   ❌ Dockerfile not found"
    exit 1
fi
echo "   ✅ Dockerfile found"

if [ ! -d "app" ]; then
    echo "   ❌ app/ directory not found"
    exit 1
fi
echo "   ✅ app/ directory found"

if [ ! -d "sql_scripts" ]; then
    echo "   ❌ sql_scripts/ directory not found"
    exit 1
fi
echo "   ✅ sql_scripts/ directory found"
echo ""

# Success message
echo "============================================"
echo "✅ All Checks Passed!"
echo "============================================"
echo ""
echo "🚀 Ready to Start Your Project!"
echo ""
echo "Run this command to start all services:"
echo "   docker compose up --build"
echo ""
echo "Or run in background:"
echo "   docker compose up --build -d"
echo ""
echo "Services will be available at:"
echo "   • FastAPI:     http://localhost:8000"
echo "   • API Docs:    http://localhost:8000/docs"
echo "   • pgAdmin:     http://localhost:5050"
echo ""
echo "To stop services:"
echo "   docker compose down"
echo ""
echo "Good luck! 🎉"
