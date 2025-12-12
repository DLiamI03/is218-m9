#!/bin/bash

# IS218 Assignment - Environment Verification Script
# This script checks if your environment is ready for the assignment

echo "🔍 IS218 Assignment Environment Check"
echo "======================================"
echo ""

# Function to check if a command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Check Docker
echo "1️⃣  Checking Docker..."
if command_exists docker; then
    DOCKER_VERSION=$(docker --version)
    echo "   ✅ Docker installed: $DOCKER_VERSION"
else
    echo "   ❌ Docker NOT installed"
    echo "   → See DOCKER_SETUP.md for installation instructions"
    exit 1
fi

# Check Docker Compose
echo ""
echo "2️⃣  Checking Docker Compose..."
if docker compose version >/dev/null 2>&1; then
    COMPOSE_VERSION=$(docker compose version)
    echo "   ✅ Docker Compose available: $COMPOSE_VERSION"
else
    echo "   ❌ Docker Compose NOT available"
    echo "   → Update Docker Desktop to the latest version"
    exit 1
fi

# Check if Docker daemon is running
echo ""
echo "3️⃣  Checking Docker daemon..."
if docker info >/dev/null 2>&1; then
    echo "   ✅ Docker daemon is running"
else
    echo "   ❌ Docker daemon is NOT running"
    echo "   → Start Docker Desktop application"
    exit 1
fi

# Check project files
echo ""
echo "4️⃣  Checking project files..."
FILES=(
    "docker-compose.yml"
    "Dockerfile"
    "requirements.txt"
    ".env"
    "app/main.py"
    "app/database.py"
    "app/models.py"
    "app/schemas.py"
)

ALL_FILES_PRESENT=true
for file in "${FILES[@]}"; do
    if [ -f "$file" ]; then
        echo "   ✅ $file"
    else
        echo "   ❌ $file (MISSING)"
        ALL_FILES_PRESENT=false
    fi
done

if [ "$ALL_FILES_PRESENT" = false ]; then
    echo ""
    echo "   ⚠️  Some files are missing. Make sure you're in the project directory."
    exit 1
fi

# Check SQL scripts
echo ""
echo "5️⃣  Checking SQL scripts..."
SQL_FILES=(
    "sql_scripts/01_create_tables.sql"
    "sql_scripts/02_insert_records.sql"
    "sql_scripts/03_query_data.sql"
    "sql_scripts/04_update_record.sql"
    "sql_scripts/05_delete_record.sql"
)

ALL_SQL_PRESENT=true
for file in "${SQL_FILES[@]}"; do
    if [ -f "$file" ]; then
        echo "   ✅ $file"
    else
        echo "   ❌ $file (MISSING)"
        ALL_SQL_PRESENT=false
    fi
done

if [ "$ALL_SQL_PRESENT" = false ]; then
    echo ""
    echo "   ⚠️  Some SQL files are missing."
    exit 1
fi

# Check if containers are running
echo ""
echo "6️⃣  Checking if containers are running..."
if docker compose ps --quiet 2>/dev/null | grep -q .; then
    echo "   ℹ️  Docker containers are currently running:"
    docker compose ps
    echo ""
    echo "   📝 To stop: docker compose down"
    echo "   📝 To restart: docker compose restart"
else
    echo "   ℹ️  No containers running yet"
    echo ""
    echo "   📝 To start: docker compose up --build"
fi

# Summary
echo ""
echo "======================================"
echo "✅ Environment Check Complete!"
echo "======================================"
echo ""
echo "📚 Next Steps:"
echo "   1. If not running, start services:"
echo "      docker compose up --build"
echo ""
echo "   2. Access the services:"
echo "      - FastAPI: http://localhost:8000"
echo "      - API Docs: http://localhost:8000/docs"
echo "      - pgAdmin: http://localhost:5050"
echo ""
echo "   3. Follow QUICK_START.md for step-by-step instructions"
echo ""
echo "Good luck! 🚀"
