# 🎯 Path Traversal Lab - Installation & Complete Commands Guide

## Executive Summary

Complete Docker-based learning environment for Path Traversal vulnerabilities with **3-line installation** and **production-ready code**.

---

## ⚡ 30-Second Quick Start

```bash
# 3 commands to get everything running:
cd path-traversal-lab
chmod +x setup.sh
./setup.sh

# Then open in browser:
open http://localhost:3000
```

**Total time**: ~5-10 minutes (first time)

---

## 📋 Complete Installation Commands

### For macOS

```bash
# 1. Install Docker (if not already installed)
brew install --cask docker

# 2. Start Docker
open /Applications/Docker.app
sleep 30

# 3. Clone or navigate to project
cd path-traversal-lab

# 4. Make scripts executable
chmod +x setup.sh verify.sh

# 5. Run automated setup
./setup.sh

# Expected output:
# ✅ Containers built successfully
# ✅ Containers started
# 📊 Container Status: Both running
# 🎉 Setup Complete! Ready to Learn
```

### For Linux (Ubuntu/Debian)

```bash
# 1. Install Docker
sudo apt-get update
sudo apt-get install docker.io docker-compose

# 2. Start Docker service
sudo systemctl start docker
sudo systemctl enable docker

# 3. Add user to docker group (optional, avoids sudo)
sudo usermod -aG docker $USER
# Log out and back in

# 4. Navigate to project
cd path-traversal-lab

# 5. Make scripts executable
chmod +x setup.sh verify.sh

# 6. Run setup
./setup.sh

# Or with sudo if not added to docker group:
sudo ./setup.sh
```

### For Windows (PowerShell)

```powershell
# 1. Install Docker Desktop
# Visit: https://docs.docker.com/desktop/install/windows-install/

# 2. Launch Docker Desktop from Start menu

# 3. Open PowerShell and navigate
cd path-traversal-lab

# 4. Run setup (in PowerShell, should work directly)
bash ./setup.sh
# or
./setup.sh

# If bash not found, use:
docker-compose build
docker-compose up -d
```

---

## 🔍 Verification Commands

```bash
# Verify Docker installation
docker --version
docker-compose --version

# Verify containers are running
docker-compose ps
# Expected: 2 containers with status "Up"

# Verify app is responding
curl http://localhost:3000/info | jq .

# Run automated verification
chmod +x verify.sh
./verify.sh
# Expected: All tests pass ✅
```

---

## 🎓 Using the Lab

### Method 1: Web Interface (Easiest)

```bash
# Option A: Auto-open in browser (macOS)
open http://localhost:3000

# Option B: Open manually in browser
# Visit: http://localhost:3000
# or: http://127.0.0.1:3000
```

**Features**:
- ✅ Interactive lessons
- ✅ Real-time testing
- ✅ Beautiful interface
- ✅ No command-line needed

### Method 2: Interactive Terminal Menu

```bash
# Access attacker container
docker-compose exec attacker-box bash

# Inside container, run:
bash /tools/scripts/attack.sh

# Menu options:
# 1. Test public file access
# 2. Perform path traversal attack
# 3. Advanced attack (system files)
# 4. Compare endpoints
# 5. Generate report
# 6. Help
# 7. Manual test
# 0. Exit
```

### Method 3: Terminal Tutorials

```bash
# Learn the concept
docker-compose exec attacker-box bash /tools/scripts/learn.sh

# Displays:
# - Concept explanation
# - Directory structure
# - Vulnerable code pattern
# - Secure code pattern
# - Attack examples
# - Prevention methods
```

### Method 4: Automated Testing

```bash
# Run automated tests
docker-compose exec attacker-box bash /tools/scripts/test.sh

# Output saved to:
docker-compose exec attacker-box cat /tools/output/results_*.log
```

### Method 5: Direct API Testing

```bash
# From your terminal/PowerShell:

# Get API info
curl http://localhost:3000/info | jq .

# Normal access (should work)
curl "http://localhost:3000/download?file=public/welcome.txt"

# Vulnerable access (path traversal - should work)
curl "http://localhost:3000/download?file=../sensitive/credentials.txt"

# Protected access (should be blocked)
curl "http://localhost:3000/download-safe?file=../sensitive/credentials.txt"

# With pretty JSON output
curl "http://localhost:3000/download?file=../sensitive/credentials.txt" | jq .
```

---

## 📊 Essential Commands Reference

### Container Management

```bash
# Start containers
docker-compose up -d
# Start in foreground (see logs):
docker-compose up

# Stop containers
docker-compose stop

# Stop and remove containers
docker-compose down

# Stop and remove everything (including volumes)
docker-compose down -v

# View running containers
docker-compose ps

# View all containers (including stopped)
docker-compose ps -a

# Restart containers
docker-compose restart
```

### Logs & Monitoring

```bash
# View all logs
docker-compose logs

# Follow logs in real-time
docker-compose logs -f

# App logs only
docker-compose logs -f vulnerable-app

# Attacker logs only
docker-compose logs -f attacker-box

# Show only last 50 lines
docker-compose logs --tail=50

# Show last 100 lines with timestamps
docker-compose logs --timestamps --tail=100

# Exit log view: Press Ctrl+C
```

### Container Interaction

```bash
# Open shell in app container
docker-compose exec vulnerable-app bash

# Open shell in attacker container
docker-compose exec attacker-box bash

# Run single command in container
docker-compose exec vulnerable-app node -v
docker-compose exec attacker-box curl http://vulnerable-app:3000

# View processes in container
docker-compose exec vulnerable-app ps aux
docker-compose exec attacker-box ps aux

# View environment variables
docker-compose exec vulnerable-app env
docker-compose exec attacker-box env
```

### Building & Rebuilding

```bash
# Build all images
docker-compose build

# Build without using cache
docker-compose build --no-cache

# Build specific container
docker-compose build vulnerable-app
docker-compose build attacker-box

# Rebuild and restart
docker-compose build --no-cache vulnerable-app
docker-compose up -d vulnerable-app
```

### Testing & Verification

```bash
# Run verification script
./verify.sh

# Check API endpoint
curl http://localhost:3000/info

# Test vulnerable endpoint
curl "http://localhost:3000/download?file=../sensitive/credentials.txt"

# Test secure endpoint
curl "http://localhost:3000/download-safe?file=../sensitive/credentials.txt"

# Check port availability
lsof -i :3000

# Test from container
docker-compose exec attacker-box curl http://vulnerable-app:3000
docker-compose exec attacker-box ping vulnerable-app
```

---

## 🛠️ Troubleshooting Commands

### Docker Daemon Not Running

```bash
# Check if Docker is running
docker ps

# Start Docker (macOS)
open /Applications/Docker.app

# Start Docker (Linux)
sudo systemctl start docker

# Verify Docker is running
docker info
```

### Port 3000 Already in Use

```bash
# Find what's using port 3000
lsof -i :3000

# Kill the process (replace XXXX with PID)
kill -9 XXXX

# Or change port in docker-compose.yml:
# Change: "3000:3000" to "3001:3000"
# Then: docker-compose up -d
```

### Containers Won't Start

```bash
# Check logs
docker-compose logs

# Full reset
docker-compose down -v
docker-compose build --no-cache
docker-compose up -d

# Wait for app to start
sleep 15

# Verify
docker-compose ps
curl http://localhost:3000/info
```

### Application Not Responding

```bash
# Wait longer (may be starting)
sleep 10

# Check container status
docker-compose ps
# Status should be: "Up (healthy)"

# Check logs
docker-compose logs vulnerable-app

# Restart app
docker-compose restart vulnerable-app

# Full restart
docker-compose down && docker-compose up -d
sleep 10
curl http://localhost:3000
```

### Insufficient Disk Space

```bash
# Clean up Docker
docker system prune -a --volumes

# Or specific cleanup
docker-compose down -v
docker image rm -f path-traversal-lab-vulnerable-app
docker image rm -f path-traversal-lab-attacker-box

# Check disk usage
docker system df
```

---

## 📁 File Inspection Commands

```bash
# View directory structure
ls -la

# View app files
ls -la app/
tree app/  # if tree is installed

# View attacker files
ls -la attacker/scripts/

# Read server.js (vulnerable code)
cat app/server.js
# or
less app/server.js

# Read Dockerfile
cat app/Dockerfile
cat attacker/Dockerfile

# Read docker-compose.yml
cat docker-compose.yml

# View public files
cat app/public/welcome.txt

# View sensitive files
cat app/sensitive/credentials.txt
```

---

## 🔄 Common Workflows

### Complete Fresh Installation

```bash
cd path-traversal-lab

# Clean everything
docker-compose down -v
docker image rm -f path-traversal-lab-vulnerable-app
docker image rm -f path-traversal-lab-attacker-box

# Build fresh
docker-compose build --no-cache

# Start fresh
docker-compose up -d

# Verify
./verify.sh
```

### Development/Testing Cycle

```bash
# Make changes to server.js
# Edit: app/server.js

# Rebuild app image
docker-compose build vulnerable-app

# Restart app
docker-compose up -d vulnerable-app

# Test changes
curl http://localhost:3000/info
```

### Learning Session

```bash
# 1. Start containers
docker-compose up -d

# 2. Open web interface
open http://localhost:3000

# 3. Or use terminal menu
docker-compose exec attacker-box bash /tools/scripts/attack.sh

# 4. Study the code
cat app/server.js

# 5. Try different attacks
docker-compose exec attacker-box bash

# Inside container:
curl "http://vulnerable-app:3000/download?file=PAYLOAD"

# 6. Stop when done
docker-compose down
```

### Teaching a Class

```bash
# Setup once
./setup.sh

# During class:
# Open browser to http://localhost:3000

# Show vulnerable endpoint
curl "http://localhost:3000/download?file=../sensitive/credentials.txt"

# Show secure endpoint
curl "http://localhost:3000/download-safe?file=../sensitive/credentials.txt"

# Let students try from their browsers
# Students visit: http://[your-ip]:3000
```

---

## 📈 Advanced Commands

### Inspect Network

```bash
# List Docker networks
docker network ls

# Inspect lab-network
docker network inspect lab-network

# Test connectivity
docker-compose exec attacker-box ping vulnerable-app
docker-compose exec attacker-box curl http://vulnerable-app:3000
```

### View Container Internals

```bash
# Inspect container details
docker inspect path-traversal-lab-app
docker inspect path-traversal-lab-attacker

# View container filesystem
docker-compose exec vulnerable-app ls -la /app

# View running processes
docker-compose exec vulnerable-app ps aux

# Get container IP
docker-compose exec vulnerable-app hostname -I
```

### Copy Files

```bash
# Copy from container to host
docker-compose cp vulnerable-app:/app/server.js ./server-backup.js

# Copy from host to container
docker-compose cp ./my-file.txt vulnerable-app:/app/

# View file
docker-compose exec vulnerable-app cat /app/my-file.txt
```

### Resource Monitoring

```bash
# Monitor resource usage
docker stats

# View container sizes
docker ps -s

# Disk usage
docker system df

# Detailed image info
docker images --no-trunc
```

---

## 🚀 One-Liner Commands

```bash
# Complete setup in one command
cd path-traversal-lab && chmod +x setup.sh && ./setup.sh

# Verify everything works
docker-compose ps && curl -s http://localhost:3000/info | jq .

# Open web interface (macOS)
sleep 5 && open http://localhost:3000

# Test vulnerability directly
curl "http://localhost:3000/download?file=../sensitive/credentials.txt" | jq .

# Run all scripts
docker-compose exec attacker-box bash -c "bash /tools/scripts/learn.sh && bash /tools/scripts/attack.sh"

# Full reset and restart
docker-compose down -v && docker-compose build --no-cache && docker-compose up -d && sleep 10 && echo "✅ Ready!"

# Check system is ready
echo "✅ Docker:" && docker --version && echo "✅ Containers:" && docker-compose ps

# Save diagnostic info
echo "Diagnostics:" > diag.txt && docker --version >> diag.txt && docker-compose ps >> diag.txt && docker-compose logs >> diag.txt

# View logs for 30 seconds
timeout 30 docker-compose logs -f

# Test from attacker container
docker-compose exec attacker-box bash -c "curl http://vulnerable-app:3000/info | jq '.endpoints'"
```

---

## 📊 Command Summary Table

| Task | Command | Time |
|------|---------|------|
| Install | `./setup.sh` | 5-10 min |
| Verify | `./verify.sh` | 1-2 min |
| Web UI | `open http://localhost:3000` | Instant |
| Learn | `docker-compose exec attacker-box bash /tools/scripts/learn.sh` | 5 min |
| Attack | `docker-compose exec attacker-box bash /tools/scripts/attack.sh` | 10 min |
| Logs | `docker-compose logs -f` | Ongoing |
| Stop | `docker-compose stop` | 5 sec |
| Start | `docker-compose up -d` | 10 sec |
| Reset | `docker-compose down -v && docker-compose up -d` | 30 sec |
| Test API | `curl http://localhost:3000/info` | 1 sec |

---

## ✅ Success Criteria

You're done when:

```bash
# All of these return success:
docker-compose ps              # Shows 2 containers "Up"
curl http://localhost:3000     # Returns 200 OK
curl http://localhost:3000/info | jq .  # Returns JSON
./verify.sh                    # Shows "ALL TESTS PASSED ✅"
open http://localhost:3000     # Web interface loads
```

---

## 🎓 What's Next

After completing the lab:

1. **Modify the code** - Try different attacks
2. **Study LFI** - Local File Inclusion (similar concept)
3. **Learn SQLi** - SQL Injection (different target)
4. **Explore RFI** - Remote File Inclusion (advanced)
5. **Build your own** - Create custom vulnerabilities

---

## 📞 Quick Help

```bash
# Forgot the commands?
cat COMMANDS.md

# Need help with installation?
cat QUICKSTART.md

# Want to learn?
open http://localhost:3000

# System not working?
./verify.sh

# Need full documentation?
cat README.md

# Understand the architecture?
cat ARCHITECTURE.md

# Lost?
cat INDEX.md
```

---

## 🎯 Cheat Sheet

```
INSTALL:      ./setup.sh
VERIFY:       ./verify.sh
LEARN:        http://localhost:3000
ATTACK:       docker-compose exec attacker-box bash /tools/scripts/attack.sh
LOGS:         docker-compose logs -f
STOP:         docker-compose down
START:        docker-compose up -d
RESET:        docker-compose down -v && docker-compose up -d
TEST:         curl http://localhost:3000/info
```

---

**You're all set! Happy Learning! 🚀**

*Version: 1.0.0 | Updated: November 2025*
