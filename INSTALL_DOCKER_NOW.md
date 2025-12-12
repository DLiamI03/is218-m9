# 🐳 Docker Desktop Installation - Quick Guide for Apple Silicon Mac

## Your Mac: Apple Silicon (M1/M2/M3) ✅

---

## 📥 Step 1: Download Docker Desktop (2 minutes)

**Click this link to download:**
### 👉 https://desktop.docker.com/mac/main/arm64/Docker.dmg

Or copy-paste this into your browser:
```
https://desktop.docker.com/mac/main/arm64/Docker.dmg
```

**File size:** ~600 MB  
**Download time:** 2-5 minutes (depending on internet speed)

---

## 💿 Step 2: Install Docker Desktop (3 minutes)

1. **Open the downloaded file**
   - Look for `Docker.dmg` in your Downloads folder
   - Double-click to open it

2. **Drag Docker to Applications**
   - You'll see a window with the Docker whale icon
   - Drag the Docker icon to the Applications folder
   - Wait for the copy to complete

3. **Open Docker Desktop**
   - Go to Applications folder (Cmd + Shift + A)
   - Find and double-click "Docker"
   - Or use Spotlight: Press Cmd + Space, type "Docker", press Enter

---

## 🔐 Step 3: First-Time Setup (5 minutes)

### Security Prompt
If you see "Docker can't be opened because Apple cannot check it":
1. Open **System Preferences** → **Security & Privacy**
2. Click **"Open Anyway"** for Docker
3. Click **"Open"** in the confirmation dialog

### Installation Wizard
1. **Accept the service agreement**
2. **Enter your Mac password** when prompted (Docker needs admin access)
3. **Choose settings:**
   - ✅ Enable system notifications (recommended)
   - ✅ Use Docker Compose V2 (already enabled by default)

### Wait for Docker to Start
- Look for the **whale icon** 🐳 in your menu bar (top right)
- When the whale icon is **steady** (not animated), Docker is ready
- This takes 30-60 seconds

---

## ✅ Step 4: Verify Installation (1 minute)

Open Terminal and run:

```bash
cd /Users/liam/Documents/IS218
./install_docker_check.sh
```

You should see:
```
✅ All Checks Passed!
🚀 Ready to Start Your Project!
```

If you see this, **you're ready to go!** 🎉

---

## 🚀 Step 5: Start Your Project

Now that Docker is installed, start your project:

```bash
cd /Users/liam/Documents/IS218
docker compose up --build
```

**What happens:**
- Downloads PostgreSQL and pgAdmin images (first time only, ~5 minutes)
- Builds your FastAPI application
- Starts all 3 services
- You'll see logs from all containers

**When it's ready, you'll see:**
```
✅ Database system is ready to accept connections
✅ Application startup complete
```

---

## 🌐 Step 6: Access Your Applications

Once running, open your browser:

| Service | URL | Login |
|---------|-----|-------|
| **FastAPI** | http://localhost:8000 | No login needed |
| **API Docs** | http://localhost:8000/docs | No login needed |
| **pgAdmin** | http://localhost:5050 | Email: admin@admin.com<br>Password: admin |

---

## 🎯 Quick Commands

```bash
# Start services (first time or after changes)
docker compose up --build

# Start services (if already built)
docker compose up

# Start in background
docker compose up -d

# Stop services
docker compose down

# Stop and remove all data (fresh start)
docker compose down -v

# View logs
docker compose logs

# Check status
docker compose ps
```

---

## 🆘 Troubleshooting

### Issue: "Docker is not running"
**Solution:** 
- Look for whale icon 🐳 in menu bar
- If not there, open Docker Desktop from Applications
- Wait 30-60 seconds for Docker to start

### Issue: "Port already in use"
**Solution:** 
- Another app is using port 5432, 5050, or 8000
- Stop other services or change ports in docker-compose.yml

### Issue: "Cannot connect to Docker daemon"
**Solution:**
- Restart Docker Desktop
- Wait for whale icon to be steady (not animated)
- Try command again

### Issue: Download is slow
**Solution:**
- Be patient, Docker images are large (first time only)
- Subsequent starts will be much faster

---

## ⏱️ Time Breakdown

| Step | Time |
|------|------|
| Download Docker | 2-5 min |
| Install Docker | 3 min |
| First setup | 5 min |
| First `docker compose up` | 5-10 min (downloads images) |
| **Total first time** | **15-23 minutes** |
| Future starts | 30 seconds |

---

## ✅ Installation Checklist

- [ ] Downloaded Docker.dmg for Apple Silicon
- [ ] Installed Docker Desktop in Applications
- [ ] Opened Docker Desktop
- [ ] Accepted service agreement
- [ ] Entered Mac password
- [ ] See whale icon 🐳 in menu bar
- [ ] Whale icon is steady (not animated)
- [ ] Ran `./install_docker_check.sh` successfully
- [ ] Ready to run `docker compose up --build`

---

## 🎓 What Docker Does for This Project

Docker provides:
1. **PostgreSQL database** - No need to install locally
2. **pgAdmin** - Web interface for database management
3. **FastAPI app** - Python web server with all dependencies
4. **Networking** - All services can talk to each other
5. **Isolation** - Won't affect your Mac's system
6. **Easy cleanup** - Remove everything with one command

---

## 🔄 Next Steps After Installation

1. ✅ Docker Desktop installed and running
2. ✅ Run verification script: `./install_docker_check.sh`
3. 🚀 Start project: `docker compose up --build`
4. 🌐 Open http://localhost:8000/docs
5. 🌐 Open http://localhost:5050 (pgAdmin)
6. 📖 Follow **QUICK_START.md** for SQL operations

---

## 💡 Pro Tips

1. **Keep Docker Desktop running** while working on the project
2. **First start is slow** (downloads images) - subsequent starts are fast
3. **Use `docker compose up -d`** to run in background
4. **Check logs** with `docker compose logs` if something seems wrong
5. **Fresh start** anytime with `docker compose down -v && docker compose up --build`

---

## 🎉 You're Almost There!

After installing Docker Desktop:
1. Run `./install_docker_check.sh` to verify
2. Run `docker compose up --build` to start
3. Open the browser URLs above
4. Follow **QUICK_START.md** for the assignment

---

**Questions?** See **DOCKER_SETUP.md** for more details or **README.md** for troubleshooting.

**Ready to install?** Click the download link at the top! 🚀
