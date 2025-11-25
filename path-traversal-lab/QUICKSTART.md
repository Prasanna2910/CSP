# 🚀 Path Traversal Lab - Quick Start Guide

Complete commands to install and run the Docker-based learning environment.

---

## 📋 Prerequisites

Make sure you have installed:

1. **Docker**: https://docs.docker.com/get-docker/
2. **Docker Compose**: Usually included with Docker Desktop

### Verify Installation

```bash
docker --version      # Should show: Docker version 20.x.x or higher
docker-compose --version  # Should show: docker-compose version 1.29.x or higher
```

### Important: Start Docker Daemon

**On macOS:**
```bash
# Option 1: Click the Docker app in Applications folder
# Option 2: Command line
open /Applications/Docker.app

# Wait 30 seconds for Docker to start, then verify:
docker ps  # Should work without errors
```

**On Linux:**
```bash
sudo systemctl start docker
docker ps  # Should work
```

**On Windows:**
```bash
# Docker Desktop should start automatically
# If not, search for "Docker Desktop" in Start menu and launch it
docker ps  # Should work
```

---

## 🚀 Installation & Startup (All Methods)

### Method 1: Automated Setup (Easiest) ⭐

```bash
# Navigate to project directory
cd path-traversal-lab

# Run automated setup script
chmod +x setup.sh
./setup.sh

# This will:
# 1. Check prerequisites
# 2. Build containers
# 3. Start containers
# 4. Wait for app to be ready
# 5. Show you what to do next
```

### Method 2: Manual Commands (Step-by-Step)

```bash
# 1. Navigate to project
cd path-traversal-lab

# 2. Build containers
docker-compose build

# 3. Start containers
docker-compose up -d

# 4. Wait a few seconds for app to start
sleep 5

# 5. Verify containers are running
docker-compose ps

# 6. Check application logs
docker-compose logs -f vulnerable-app
# (Press Ctrl+C to exit)
```

### Method 3: One-Liner

```bash
cd path-traversal-lab && docker-compose build && docker-compose up -d && sleep 5 && echo "✅ Setup complete! Visit http://localhost:3000"
```

---

## 🎓 Using the Lab

### Access the Web Interface (Best for Beginners)

```bash
# Open in your browser
open http://localhost:3000

# Or manually visit:
# http://localhost:3000
# http://127.0.0.1:3000
# http://localhost:3000/info
```

### Interactive Terminal-Based Learning

```bash
# Enter the attacker container
docker-compose exec attacker-box bash

# Inside the container, choose one:

# Option 1: Interactive attack menu
bash /tools/scripts/attack.sh

# Option 2: Educational quick reference
bash /tools/scripts/learn.sh

# Option 3: Automated tests
bash /tools/scripts/test.sh

# Option 4: Custom manual testing
curl http://vulnerable-app:3000/info
curl "http://vulnerable-app:3000/download?file=public/welcome.txt"
curl "http://vulnerable-app:3000/download?file=../sensitive/credentials.txt"
```

### Direct API Testing (From Your Machine)

```bash
# Test 1: Normal access (should work)
curl "http://localhost:3000/download?file=public/welcome.txt"

# Test 2: Path traversal attack (vulnerable endpoint - should work)
curl "http://localhost:3000/download?file=../sensitive/credentials.txt"

# Test 3: Secure endpoint (should be blocked)
curl "http://localhost:3000/download-safe?file=../sensitive/credentials.txt"

# Test 4: Get API info
curl "http://localhost:3000/info" | jq .
```

### View Test Results

```bash
# Check what tests produced
docker-compose exec attacker-box ls -la /tools/output/

# View test results
docker-compose exec attacker-box cat /tools/output/results_*.log
```

---

## 📊 Monitoring & Logs

### View Real-Time Logs

```bash
# Application logs
docker-compose logs -f vulnerable-app

# Attacker logs
docker-compose logs -f attacker-box

# Both containers
docker-compose logs -f

# Exit logs view
# Press Ctrl+C
```

### Container Status

```bash
# Show running containers
docker-compose ps

# Show all containers (including stopped)
docker-compose ps -a

# Get container IDs
docker container ls
```

---

## 🛠️ Management Commands

### Stop Containers

```bash
# Stop all containers (keep data)
docker-compose stop

# Or
docker-compose down
```

### Start Containers Again

```bash
# Restart after stopping
docker-compose start

# Or use up for fresh start
docker-compose up -d
```

### Complete Reset

```bash
# Remove everything (containers, networks, volumes)
docker-compose down -v

# Rebuild and restart
docker-compose up -d

# Clean rebuild (no cache)
docker-compose build --no-cache
docker-compose up -d
```

### Remove Docker Images

```bash
# If you want to completely clean up:
docker-compose down
docker rmi path-traversal-lab-vulnerable-app
docker rmi path-traversal-lab-attacker-box

# Or remove all unused images
docker image prune -a
```

---

## 🐛 Troubleshooting

### Problem: "Cannot connect to Docker daemon"

```bash
# Solution 1: Start Docker
open /Applications/Docker.app  # macOS
# or
sudo systemctl start docker    # Linux

# Verify Docker is running
docker ps
```

### Problem: "Port 3000 is already in use"

```bash
# Find what's using port 3000
lsof -i :3000

# Kill the process (replace XXXX with PID)
kill -9 XXXX

# Or change docker-compose.yml port mapping:
# Change: "3000:3000" to "3001:3000"
# Then: docker-compose up -d
```

### Problem: "Build fails" or "containers won't start"

```bash
# Clean rebuild
docker-compose down -v
docker-compose build --no-cache
docker-compose up -d

# Check logs for errors
docker-compose logs
```

### Problem: "Application not responding at http://localhost:3000"

```bash
# Wait a bit longer (may take 10-15 seconds)
sleep 10

# Check container status
docker-compose ps

# View application logs
docker-compose logs vulnerable-app

# Try accessing health endpoint
curl http://localhost:3000/info
```

### Problem: "Scripts don't have execute permissions"

```bash
# Make setup script executable
chmod +x setup.sh

# Make attacker scripts executable
chmod +x attacker/scripts/*.sh

# Or use bash directly
bash setup.sh
bash attacker/scripts/attack.sh
```

---

## 📚 Full Learning Path

```bash
# 1. Setup the lab
./setup.sh

# 2. Open web interface
open http://localhost:3000

# 3. Learn the concept (in browser or terminal)
docker-compose exec attacker-box bash /tools/scripts/learn.sh

# 4. Try the interactive menu
docker-compose exec attacker-box bash /tools/scripts/attack.sh

# 5. Run automated tests
docker-compose exec attacker-box bash /tools/scripts/test.sh

# 6. Study the code
cat app/server.js

# 7. Read full documentation
cat README.md

# 8. Experiment and practice!
docker-compose exec attacker-box bash
```

---

## ✅ Verification Checklist

After setup, verify everything works:

```bash
# ✓ Containers are running
docker-compose ps
# Should show: vulnerable-app (healthy) and attacker-box (up)

# ✓ Port 3000 is accessible
curl http://localhost:3000 -I
# Should return: HTTP/1.1 200 OK

# ✓ API endpoint works
curl http://localhost:3000/info | jq .
# Should return JSON

# ✓ Vulnerability is exploitable
curl "http://localhost:3000/download?file=../sensitive/credentials.txt" | jq .
# Should return file contents

# ✓ Protection works
curl "http://localhost:3000/download-safe?file=../sensitive/credentials.txt" | jq .
# Should return error: Access denied

# ✓ Web interface loads
# Open http://localhost:3000 in browser
# Should see beautiful interactive interface
```

All checks passing = ✅ Lab is fully functional!

---

## 🎯 Key Commands Summary

```bash
# Setup
./setup.sh

# View web interface
open http://localhost:3000

# Interactive learning
docker-compose exec attacker-box bash /tools/scripts/attack.sh

# Manual testing
curl "http://localhost:3000/download?file=../sensitive/credentials.txt"

# View logs
docker-compose logs -f

# Stop everything
docker-compose down

# Start again
docker-compose up -d
```

---

## 📞 Getting Help

### If something doesn't work:

1. **Check prerequisites**: Docker and Docker Compose installed?
2. **Start Docker daemon**: Is Docker actually running?
3. **Read logs**: `docker-compose logs` shows detailed errors
4. **Try reset**: `docker-compose down -v && docker-compose up -d`
5. **Check README**: Full documentation in README.md

### Useful debugging commands:

```bash
# Show all details
docker-compose logs

# Just errors
docker-compose logs 2>&1 | grep -i error

# App health
curl http://localhost:3000/info

# Container details
docker-compose exec vulnerable-app ps aux

# Network connectivity (from attacker)
docker-compose exec attacker-box ping vulnerable-app
```

---

## 🎉 You're All Set!

```bash
# Quick start in 3 commands:
cd path-traversal-lab
./setup.sh
open http://localhost:3000

# Happy Learning! 🎓
```

---

**Last Updated**: November 2025
**Version**: 1.0.0
