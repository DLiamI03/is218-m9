# 🖥️ Moving Your IS218 Project to Windows

## ✅ Good Decision!

Moving to your more powerful Windows desktop is a smart choice if Docker is slow on your Mac. This guide will help you transfer everything.

---

## 📦 Option 1: Transfer via GitHub (Recommended - 10 minutes)

This is the cleanest and most professional way.

### On Your Mac:

```bash
cd /Users/liam/Documents/IS218

# Initialize git (if not already done)
git init

# Add all files
git add .

# Commit
git commit -m "Initial commit: IS218 FastAPI project"

# Create repo on GitHub and push
# Go to: https://github.com/new
# Create repo named: is218-fastapi-postgresql
# Then run:
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/is218-fastapi-postgresql.git
git push -u origin main
```

### On Your Windows Desktop:

```bash
# Open PowerShell or Command Prompt
cd C:\Users\YourName\Documents

# Clone the repository
git clone https://github.com/YOUR_USERNAME/is218-fastapi-postgresql.git

# Navigate to project
cd is218-fastapi-postgresql
```

---

## 📦 Option 2: Direct Transfer (USB/Network - 5 minutes)

If you don't want to use GitHub yet:

### Method A: USB Drive
1. Copy entire `/Users/liam/Documents/IS218` folder to USB drive
2. Plug USB into Windows PC
3. Copy folder to `C:\Users\YourName\Documents\IS218`

### Method B: Cloud Storage (Dropbox/Google Drive/OneDrive)
1. Upload `/Users/liam/Documents/IS218` folder to cloud
2. Download on Windows to `C:\Users\YourName\Documents\IS218`

### Method C: Network Share (if on same network)
1. Enable file sharing on Mac
2. Connect from Windows
3. Copy folder directly

---

## 🐳 Installing Docker Desktop on Windows

### Step 1: System Requirements

**Your Windows PC needs:**
- ✅ Windows 10/11 (64-bit)
- ✅ WSL 2 (Windows Subsystem for Linux)
- ✅ Virtualization enabled in BIOS
- ✅ 4GB RAM minimum (8GB+ recommended)

### Step 2: Download Docker Desktop

**Click here:** https://desktop.docker.com/win/main/amd64/Docker%20Desktop%20Installer.exe

Or go to: https://www.docker.com/products/docker-desktop/

### Step 3: Install Docker Desktop

1. **Run the installer** (`Docker Desktop Installer.exe`)
2. **Check these options:**
   - ✅ Use WSL 2 instead of Hyper-V (recommended)
   - ✅ Add shortcut to desktop
3. **Click "Ok"** and wait for installation
4. **Restart your computer** when prompted (required!)

### Step 4: First Launch

1. **Open Docker Desktop** from Start menu
2. **Accept the service agreement**
3. **Choose WSL 2 backend** (if asked)
4. **Wait for Docker to start** (look for green icon in system tray)
5. **Skip tutorial** (or complete if interested)

### Step 5: Enable WSL 2 (if needed)

If you see an error about WSL 2, run this in PowerShell as Administrator:

```powershell
wsl --install
```

Then restart your computer.

---

## 🚀 Running Your Project on Windows

### Option 1: PowerShell (Recommended)

Open PowerShell and run:

```powershell
# Navigate to project
cd C:\Users\YourName\Documents\IS218

# Verify environment (you may need to use bash for this script)
# Or skip and go directly to docker compose

# Start services
docker compose up --build
```

### Option 2: Command Prompt

```cmd
cd C:\Users\YourName\Documents\IS218
docker compose up --build
```

### Option 3: WSL 2 Ubuntu (Most similar to Mac)

```bash
# Open Ubuntu terminal (from Start menu)
cd /mnt/c/Users/YourName/Documents/IS218
./check_environment.sh
docker compose up --build
```

---

## 📝 Windows-Specific Notes

### File Paths
- **Mac:** `/Users/liam/Documents/IS218`
- **Windows (PowerShell):** `C:\Users\YourName\Documents\IS218`
- **Windows (WSL):** `/mnt/c/Users/YourName/Documents/IS218`

### Line Endings
The project files use Unix line endings (LF). This is fine - Docker will handle it.

### Scripts
- `.sh` scripts work in WSL/Git Bash
- Or just skip scripts and use Docker commands directly

---

## ⚡ Windows Docker is Often Faster!

You'll likely see better performance because:
- ✅ Better CPU on your desktop
- ✅ More RAM available
- ✅ Better disk I/O
- ✅ WSL 2 is very efficient

---

## 🎯 Quick Start on Windows

### After Docker Desktop is installed and running:

```powershell
# Navigate to project
cd C:\Users\YourName\Documents\IS218

# Start everything
docker compose up --build
```

Wait for services to start, then open:
- **FastAPI:** http://localhost:8000
- **API Docs:** http://localhost:8000/docs
- **pgAdmin:** http://localhost:5050

---

## ✅ Windows Installation Checklist

- [ ] Transferred project to Windows PC
- [ ] Downloaded Docker Desktop for Windows
- [ ] Installed Docker Desktop
- [ ] Restarted computer
- [ ] Launched Docker Desktop
- [ ] Docker icon is green in system tray
- [ ] Opened PowerShell/Terminal
- [ ] Navigated to project folder
- [ ] Ran `docker compose up --build`
- [ ] Accessed http://localhost:8000/docs
- [ ] Accessed http://localhost:5050

---

## 🆘 Windows Troubleshooting

### "WSL 2 installation is incomplete"
**Solution:**
```powershell
# Run as Administrator
wsl --install
wsl --set-default-version 2
```
Restart computer.

### "Docker Desktop failed to start"
**Solution:**
1. Enable virtualization in BIOS
2. Open Task Manager → Performance tab
3. Check if "Virtualization" is enabled
4. If not, restart and enter BIOS (usually F2/F12/DEL during boot)
5. Enable Intel VT-x or AMD-V

### "Cannot connect to Docker daemon"
**Solution:**
1. Open Docker Desktop
2. Wait for green icon in system tray
3. Try command again

### Port conflicts
**Solution:**
- Windows Defender Firewall may block ports
- Go to Windows Security → Firewall → Allow an app
- Allow Docker Desktop

---

## 💡 Pro Tips for Windows

1. **Use PowerShell** (not Command Prompt) - it's more powerful
2. **Install Windows Terminal** from Microsoft Store - much better experience
3. **Use WSL 2** - gives you a Linux environment on Windows
4. **Pin Docker Desktop** to taskbar for easy access
5. **Enable WSL integration** in Docker Desktop settings

---

## 🎓 Commands for Windows

### PowerShell Commands:
```powershell
# Navigate
cd C:\Users\YourName\Documents\IS218

# Start services
docker compose up --build

# Start in background
docker compose up -d

# Stop services
docker compose down

# View logs
docker compose logs

# Check status
docker compose ps
```

### All the same Docker commands work on Windows!

---

## 🔄 What Stays the Same

✅ All Docker commands are identical  
✅ All URLs are the same (localhost:8000, etc.)  
✅ All SQL scripts work exactly the same  
✅ pgAdmin works identically  
✅ FastAPI works identically  
✅ Assignment steps are the same  

Only difference: file paths and how you open terminals!

---

## 🎉 Benefits of Using Windows Desktop

1. ✅ **Better performance** - More powerful CPU
2. ✅ **More RAM** - Faster Docker operations
3. ✅ **Better for development** - If it's your main machine
4. ✅ **WSL 2** - Great Linux experience on Windows
5. ✅ **PowerShell** - Powerful terminal

---

## 📋 Migration Steps Summary

1. **Transfer project** (USB/Cloud/GitHub)
2. **Install Docker Desktop** on Windows
3. **Restart computer**
4. **Open Docker Desktop** (wait for green icon)
5. **Open PowerShell**
6. **Navigate to project folder**
7. **Run `docker compose up --build`**
8. **Continue with QUICK_START.md**

---

## 🚀 After Migration

Once running on Windows, continue with:
- **QUICK_START.md** - Step-by-step assignment guide
- **SCREENSHOT_GUIDE.md** - What screenshots to capture
- **REFLECTION_TEMPLATE.md** - Answer questions

Everything else remains exactly the same!

---

## 🆘 Need Help?

- **Docker Desktop Windows docs:** https://docs.docker.com/desktop/install/windows-install/
- **WSL 2 installation:** https://learn.microsoft.com/en-us/windows/wsl/install
- **Project README:** Same instructions work on Windows

---

## ⏱️ Time Estimate for Windows Setup

| Step | Time |
|------|------|
| Transfer project files | 5-10 min |
| Download Docker Desktop | 5 min |
| Install Docker Desktop | 5 min |
| Computer restart | 2 min |
| First Docker compose up | 5-10 min |
| **Total** | **22-32 minutes** |

Much faster than struggling with a slow Mac!

---

## 💪 You Made the Right Choice!

Using your more powerful Windows desktop will:
- Save you time and frustration
- Give you a better development experience
- Run Docker much more smoothly
- Complete the assignment faster

**Ready to switch? Follow the transfer steps above!** 🚀

---

## 📧 Quick Reference

**Docker Desktop Windows:** https://desktop.docker.com/win/main/amd64/Docker%20Desktop%20Installer.exe

**Your project location (Windows):** `C:\Users\YourName\Documents\IS218`

**Start command:** `docker compose up --build`

**URLs remain the same:**
- http://localhost:8000
- http://localhost:8000/docs
- http://localhost:5050

---

Good luck with the Windows setup! It should be much smoother! 💪
