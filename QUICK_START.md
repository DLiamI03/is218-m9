# Quick Start Checklist

Use this checklist to complete the assignment step by step.

## 🔧 Prerequisites Setup

- [ ] Docker Desktop installed on your system
  - If not installed, see [DOCKER_SETUP.md](DOCKER_SETUP.md)
- [ ] Docker Desktop is running (check menu bar for whale icon)
- [ ] Terminal/command line ready
- [ ] Web browser ready

## 📁 Project Files Check

- [ ] All files present in `/Users/liam/Documents/IS218`:
  - [ ] `docker-compose.yml`
  - [ ] `Dockerfile`
  - [ ] `requirements.txt`
  - [ ] `.env`
  - [ ] `app/` directory with Python files
  - [ ] `sql_scripts/` directory with SQL files

## 🚀 Part 1: Environment Setup

### Start Docker Services
- [ ] Open terminal
- [ ] Navigate to project: `cd /Users/liam/Documents/IS218`
- [ ] Run: `docker compose up --build`
- [ ] Wait for all services to start (may take 3-5 minutes first time)
- [ ] **📸 SCREENSHOT**: Terminal showing all services started

### Verify Services Running
- [ ] Check FastAPI: http://localhost:8000
  - Should see JSON welcome message
  - **📸 SCREENSHOT**: Browser showing root endpoint
- [ ] Check FastAPI Docs: http://localhost:8000/docs
  - Should see Swagger UI with API endpoints
  - **📸 SCREENSHOT**: API documentation page
- [ ] Check pgAdmin: http://localhost:5050
  - Should see pgAdmin login page
  - **📸 SCREENSHOT**: pgAdmin login page

## 🗄️ Part 2: pgAdmin Configuration

### Login to pgAdmin
- [ ] Navigate to http://localhost:5050
- [ ] Login with:
  - Email: `admin@admin.com`
  - Password: `admin`
- [ ] **📸 SCREENSHOT**: pgAdmin dashboard after login

### Register PostgreSQL Server
- [ ] Right-click "Servers" → "Register" → "Server"
- [ ] General tab:
  - Name: `FastAPI Database` (or your choice)
- [ ] Connection tab:
  - Host: `db` (important: not localhost!)
  - Port: `5432`
  - Maintenance database: `fastapi_db`
  - Username: `postgres`
  - Password: `postgres`
  - ✅ Save password
- [ ] Click "Save"
- [ ] **📸 SCREENSHOT**: Server registration dialog
- [ ] **📸 SCREENSHOT**: Connected server in left panel

### Open Query Tool
- [ ] Expand: Servers → FastAPI Database → Databases → fastapi_db
- [ ] Right-click `fastapi_db` → "Query Tool"
- [ ] **📸 SCREENSHOT**: Empty Query Tool window

## 📊 Part 3: SQL Operations

### (A) Create Tables
- [ ] Open file: `sql_scripts/01_create_tables.sql`
- [ ] Copy entire contents
- [ ] Paste into pgAdmin Query Tool
- [ ] Click Execute (F5 or play button)
- [ ] Verify "Query returned successfully" message
- [ ] **📸 SCREENSHOT**: CREATE users table execution
- [ ] **📸 SCREENSHOT**: CREATE calculations table execution

### Verify Tables Created
- [ ] In left panel: Schemas → public → Tables (refresh if needed)
- [ ] Should see: `users` and `calculations` tables
- [ ] **📸 SCREENSHOT**: Tables list showing both tables

### (B) Insert Records
- [ ] Open file: `sql_scripts/02_insert_records.sql`
- [ ] Copy the INSERT users statement
- [ ] Paste into Query Tool and execute
- [ ] Should see "INSERT 0 2"
- [ ] **📸 SCREENSHOT**: INSERT users execution
- [ ] Copy the INSERT calculations statement
- [ ] Paste into Query Tool and execute
- [ ] Should see "INSERT 0 3"
- [ ] **📸 SCREENSHOT**: INSERT calculations execution

### (C) Query Data
- [ ] Open file: `sql_scripts/03_query_data.sql`

#### Query 1: All Users
- [ ] Copy: `SELECT * FROM users;`
- [ ] Execute in Query Tool
- [ ] Should see 2 rows (alice and bob)
- [ ] **📸 SCREENSHOT**: Users query results

#### Query 2: All Calculations
- [ ] Copy: `SELECT * FROM calculations;`
- [ ] Execute in Query Tool
- [ ] Should see 3 rows with operations
- [ ] **📸 SCREENSHOT**: Calculations query results

#### Query 3: JOIN
- [ ] Copy the JOIN query
- [ ] Execute in Query Tool
- [ ] Should see usernames with their calculations
- [ ] **📸 SCREENSHOT**: JOIN query results

### (D) Update a Record
- [ ] Open file: `sql_scripts/04_update_record.sql`
- [ ] Copy the UPDATE statement
- [ ] Execute in Query Tool
- [ ] Should see "UPDATE 1"
- [ ] **📸 SCREENSHOT**: UPDATE execution
- [ ] Copy the verification SELECT
- [ ] Execute to verify result changed to 6
- [ ] **📸 SCREENSHOT**: Updated record verification

### (E) Delete a Record
- [ ] Open file: `sql_scripts/05_delete_record.sql`
- [ ] Copy the DELETE statement
- [ ] Execute in Query Tool
- [ ] Should see "DELETE 1"
- [ ] **📸 SCREENSHOT**: DELETE execution
- [ ] Copy the verification SELECT
- [ ] Execute to verify only 2 calculations remain
- [ ] **📸 SCREENSHOT**: Remaining records after deletion

## 🔌 Part 4: FastAPI Testing (Optional but Recommended)

- [ ] Visit http://localhost:8000/docs
- [ ] Try GET /users/ endpoint
  - Click "Try it out" → "Execute"
  - Should see alice and bob
  - **📸 SCREENSHOT**: API response for users
- [ ] Try GET /calculations/ endpoint
  - Should see remaining calculations
  - **📸 SCREENSHOT**: API response for calculations
- [ ] Try GET /health endpoint
  - Should show database connected
  - **📸 SCREENSHOT**: Health check response

## 📝 Part 5: Documentation

### Create Screenshot Document
- [ ] Create a new Word document or use Google Docs
- [ ] Title: "IS218 Assignment - Docker Compose with FastAPI and PostgreSQL"
- [ ] Add your name and date
- [ ] Insert all screenshots with captions (see SCREENSHOT_GUIDE.md)
- [ ] Organize into sections:
  - Setup (screenshots 1-7)
  - Create Tables (screenshots 8-10)
  - Insert Records (screenshots 11-12)
  - Query Data (screenshots 13-15)
  - Update Record (screenshots 16-17)
  - Delete Record (screenshots 18-19)
  - FastAPI Testing (screenshots 20-22)
- [ ] Add brief explanations for each section
- [ ] Save as PDF: "IS218_Assignment_[YourName].pdf"

### Write Reflection
- [ ] Open `REFLECTION_TEMPLATE.md`
- [ ] Answer all questions
- [ ] Be specific about challenges and learnings
- [ ] Explain database relationships
- [ ] Save as: "IS218_Reflection_[YourName].pdf"

## 🎯 Part 6: GitHub Repository

### Prepare Repository
- [ ] Ensure all files are in `/Users/liam/Documents/IS218`
- [ ] Create `.gitignore` (already included)
- [ ] Check that these files exist:
  - [ ] docker-compose.yml
  - [ ] Dockerfile
  - [ ] requirements.txt
  - [ ] .env
  - [ ] README.md
  - [ ] All app/ files
  - [ ] All sql_scripts/ files
  - [ ] REFLECTION_TEMPLATE.md
  - [ ] SCREENSHOT_GUIDE.md
  - [ ] QUICK_START.md (this file)

### Create GitHub Repository
- [ ] Go to https://github.com/new
- [ ] Repository name: `is218-fastapi-postgresql` (or your choice)
- [ ] Choose: Public
- [ ] Do NOT initialize with README (we already have one)
- [ ] Click "Create repository"

### Push to GitHub
```bash
cd /Users/liam/Documents/IS218
git init
git add .
git commit -m "Initial commit: FastAPI with PostgreSQL assignment"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git
git push -u origin main
```

- [ ] Commands executed successfully
- [ ] Visit your GitHub repository URL
- [ ] Verify all files are visible
- [ ] **📸 SCREENSHOT**: GitHub repository page

## 📤 Part 7: Final Submission

### Documents to Submit
- [ ] GitHub repository link
- [ ] Screenshot document (Word/PDF)
- [ ] Reflection document (Word/PDF)

### Pre-Submission Checklist
- [ ] All screenshots are clear and readable
- [ ] Each screenshot has a descriptive caption
- [ ] Reflection answers all questions thoroughly
- [ ] GitHub repository is accessible (public or shared)
- [ ] All required SQL operations demonstrated
- [ ] Docker services work correctly
- [ ] README.md is complete and helpful

### Submit to Your Learning Management System
- [ ] Submit GitHub repository URL
- [ ] Upload screenshot document
- [ ] Upload reflection document
- [ ] Double-check all files uploaded correctly

## 🧹 Cleanup (After Submission)

When you're done and want to free up space:

```bash
# Stop all services
docker compose down

# Remove all data (including database)
docker compose down -v

# Remove Docker images (optional, saves significant space)
docker rmi is218-web
docker rmi postgres:15
docker rmi dpage/pgadmin4:latest
```

## ✅ Final Verification

- [ ] All services started successfully
- [ ] All SQL operations completed
- [ ] All screenshots captured (22+)
- [ ] Documentation complete
- [ ] GitHub repository created and pushed
- [ ] Reflection written
- [ ] Assignment submitted

---

## 🆘 Need Help?

- **Docker issues**: See [DOCKER_SETUP.md](DOCKER_SETUP.md)
- **Screenshot guidance**: See [SCREENSHOT_GUIDE.md](SCREENSHOT_GUIDE.md)
- **SQL questions**: Review [README.md](README.md) SQL Operations section
- **Reflection help**: See [REFLECTION_TEMPLATE.md](REFLECTION_TEMPLATE.md)

---

## ⏱️ Estimated Time

- Docker setup and start: 15-20 minutes
- pgAdmin configuration: 10 minutes
- SQL operations and screenshots: 30-40 minutes
- FastAPI testing: 10 minutes
- Documentation and reflection: 45-60 minutes
- GitHub setup: 10 minutes

**Total**: 2-3 hours

---

**Good luck! You've got this! 🚀**

---

## 📋 Quick Reference

### Important URLs
- FastAPI: http://localhost:8000
- API Docs: http://localhost:8000/docs
- pgAdmin: http://localhost:5050

### Login Credentials
- **pgAdmin**: admin@admin.com / admin
- **PostgreSQL**: postgres / postgres
- **Database**: fastapi_db

### Key Commands
```bash
# Start services
docker compose up --build

# Stop services
docker compose down

# View logs
docker compose logs

# Fresh start
docker compose down -v && docker compose up --build
```
