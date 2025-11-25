# 🔧 Path Traversal Lab - Complete Installation & Commands Guide

This document provides all commands needed to install, run, and manage the Path Traversal Lab environment.

---

## 📋 Table of Contents

1. [Prerequisites](#prerequisites)
2. [Quick Installation](#quick-installation)
3. [Manual Installation](#manual-installation)
4. [Verification](#verification)
5. [Usage Commands](#usage-commands)
6. [Troubleshooting](#troubleshooting)
7. [Advanced Commands](#advanced-commands)

---

## Prerequisites

### macOS

```bash
# 1. Install Docker Desktop
# Visit: https://docs.docker.com/desktop/install/mac-install/
# Or use Homebrew:
brew install --cask docker

# 2. Start Docker
open /Applications/Docker.app

# 3. Verify installation
docker --version        # Docker version 20.10.x or higher
docker-compose --version # docker-compose version 1.29.x or higher
docker ps              # Should show: "CONTAINER ID IMAGE COMMAND"
```

### Linux (Ubuntu/Debian)

```bash
# 1. Install Docker
sudo apt-get update
sudo apt-get install docker.io docker-compose

# 2. Start Docker service
sudo systemctl start docker
sudo systemctl enable docker

# 3. Add your user to docker group (optional, to avoid sudo)
sudo usermod -aG docker $USER
# Then logout and login again

# 4. Verify installation
docker --version
docker-compose --version
docker ps
```

### Windows

```bash
# 1. Install Docker Desktop for Windows
# Visit: https://docs.docker.com/desktop/install/windows-install/

# 2. Start Docker Desktop
# Search "Docker Desktop" in Start menu and launch

# 3. Open PowerShell and verify
docker --version
docker-compose --version
docker ps
```

---

## 🚀 Quick Installation (Recommended)

### Fastest Way (3 Commands)

```bash
# 1. Navigate to project
cd path-traversal-lab

# 2. Run automated setup
chmod +x setup.sh
./setup.sh

# That's it! The script will:
# - Check Docker is installed
# - Build containers
# - Start services
# - Verify everything works
# - Show next steps
```

### What Happens
- Builds Docker images (~2-5 minutes first time)
- Starts containers (vulnerable-app and attacker-box)
- Waits for application to be ready
- Shows status and next steps

### Expected Output
```
🎓 Path Traversal Lab running on http://0.0.0.0:3000
✅ Container Status:
NAME                         STATUS
path-traversal-lab-app       Up (healthy)
path-traversal-lab-attacker  Up
```

---

## Manual Installation

For step-by-step control over the installation:

### Step 1: Navigate to Project

```bash
cd /path/to/path-traversal-lab
```

### Step 2: Build Docker Images

```bash
# Build all containers from Dockerfiles
docker-compose build

# Expected: Creates two images
# - path-traversal-lab-vulnerable-app
# - path-traversal-lab-attacker-box

# To rebuild without using cache:
docker-compose build --no-cache

# Show built images:
docker images | grep path-traversal
```

### Step 3: Start Containers

```bash
# Start all services in background
docker-compose up -d

# Expected output:
# Creating path-traversal-lab-app ...
# Creating path-traversal-lab-attacker ...
# Done

# Or run in foreground to see logs:
docker-compose up
# (Press Ctrl+C to stop)
```

### Step 4: Verify Services are Running

```bash
# Check container status
docker-compose ps

# Expected:
# NAME                         STATUS
# path-traversal-lab-app       Up (healthy)
# path-traversal-lab-attacker  Up

# View logs
docker-compose logs

# Wait for app to be ready (first 10 seconds)
sleep 10
```

### Step 5: Verify Application Works

```bash
# Test the API
curl http://localhost:3000/info

# Expected: JSON response with endpoints
# {
#   "lab": "Path Traversal Attack Learning Environment",
#   "endpoints": { ... }
# }
```

---

## ✅ Verification

### Quick Verification

```bash
# Run automated verification script
chmod +x verify.sh
./verify.sh

# Shows:
# - All prerequisites
# - Project files
# - Docker images
# - Running containers
# - Network connectivity
# - API endpoints
# - Vulnerability status
```

### Manual Verification

```bash
# 1. Check containers are running
docker-compose ps
# Both containers should show "Up" status

# 2. Check web interface loads
curl http://localhost:3000 -I
# Should return: HTTP/1.1 200 OK

# 3. Test API endpoint
curl http://localhost:3000/info | jq .
# Should return JSON with endpoints

# 4. Test vulnerable endpoint
curl "http://localhost:3000/download?file=public/welcome.txt"
# Should return file content

# 5. Test path traversal (vulnerable)
curl "http://localhost:3000/download?file=../sensitive/credentials.txt"
# Should return credentials.txt content (VULNERABLE!)

# 6. Test secure endpoint
curl "http://localhost:3000/download-safe?file=../sensitive/credentials.txt"
# Should return: { error: "Access denied" } (PROTECTED!)
```

---

## 🎓 Usage Commands

### Access Web Interface

```bash
# Open in default browser (macOS)
open http://localhost:3000

# Open in default browser (Linux)
xdg-open http://localhost:3000

# Manual browser access
# Visit: http://localhost:3000
# Or: http://127.0.0.1:3000
# Or: http://localhost:3000/info
```

### Terminal-Based Learning

```bash
# Enter attacker container shell
docker-compose exec attacker-box bash

# Once inside the container, you can:

# 1. Learn the concept
bash /tools/scripts/learn.sh

# 2. Interactive attack menu
bash /tools/scripts/attack.sh
# Menu options:
# 1. Test public file access
# 2. Perform path traversal attack
# 3. Advanced attack
# 4. Compare vulnerable vs secure
# 5. Generate report
# 6. Help
# 7. Manual test
# 0. Exit

# 3. Run automated tests
bash /tools/scripts/test.sh
# Results saved to: /tools/output/results_*.log

# 4. Manual testing from container
curl http://vulnerable-app:3000/info
curl "http://vulnerable-app:3000/download?file=../sensitive/credentials.txt"
```

### Direct API Testing (From Your Machine)

```bash
# Test 1: Get API info
curl http://localhost:3000/info | jq .

# Test 2: Access public file (should work)
curl "http://localhost:3000/download?file=public/welcome.txt"

# Test 3: Path traversal - vulnerable endpoint (should work)
curl "http://localhost:3000/download?file=../sensitive/credentials.txt"

# Test 4: Path traversal - secure endpoint (should fail)
curl "http://localhost:3000/download-safe?file=../sensitive/credentials.txt"

# Test 5: Pretty print responses
curl "http://localhost:3000/info" | jq '.'

# Test 6: With verbose output
curl -v "http://localhost:3000/download?file=../sensitive/credentials.txt"
```

### View Logs

```bash
# Real-time logs from app
docker-compose logs -f vulnerable-app

# Real-time logs from attacker
docker-compose logs -f attacker-box

# All logs
docker-compose logs -f

# Exit log view: Press Ctrl+C
```

### Container Interaction

```bash
# Execute command in container
docker-compose exec vulnerable-app node -v
docker-compose exec attacker-box bash -c "curl http://vulnerable-app:3000/info"

# Interactive shell
docker-compose exec vulnerable-app bash
docker-compose exec attacker-box bash

# View container details
docker-compose exec vulnerable-app ps aux
docker-compose exec attacker-box env
```

---

## 🛠️ Troubleshooting

### Docker Daemon Not Running

**Problem**: "Cannot connect to Docker daemon"

```bash
# macOS: Start Docker
open /Applications/Docker.app
sleep 30  # Wait for Docker to start

# Linux: Start Docker service
sudo systemctl start docker

# Windows: Launch Docker Desktop from Start menu

# Verify:
docker ps
```

### Port 3000 Already in Use

**Problem**: "Port 3000 is already in use"

```bash
# Find what's using port 3000
lsof -i :3000

# Kill the process (replace XXXX with PID)
kill -9 XXXX

# Or change the port in docker-compose.yml
# Change: "3000:3000" to "3001:3000"
# Then: docker-compose up -d
```

### Containers Won't Start

**Problem**: "Error response from daemon"

```bash
# Check Docker is running
docker ps

# Check for errors
docker-compose logs

# Full rebuild
docker-compose down -v
docker-compose build --no-cache
docker-compose up -d

# Check container status
docker-compose ps
```

### Application Not Responding

**Problem**: "Connection refused" when accessing localhost:3000

```bash
# Wait longer (app may be starting)
sleep 15
curl http://localhost:3000

# Check container is healthy
docker-compose ps
# Status should be: "Up (healthy)"

# View app logs
docker-compose logs vulnerable-app

# Restart just the app
docker-compose restart vulnerable-app

# Full restart
docker-compose down
docker-compose up -d
sleep 10
curl http://localhost:3000
```

### Scripts Permission Issues

**Problem**: "Permission denied" when running scripts

```bash
# Make scripts executable
chmod +x setup.sh verify.sh
chmod +x attacker/scripts/*.sh

# Or run with bash directly
bash setup.sh
bash verify.sh
bash attacker/scripts/attack.sh
```

### Out of Disk Space

**Problem**: "no space left on device"

```bash
# Clean up Docker
docker system prune -a --volumes

# Or manually remove
docker-compose down -v
docker image rm -f path-traversal-lab-vulnerable-app
docker image rm -f path-traversal-lab-attacker-box
```

---

## 🔄 Common Management Commands

### Stop Everything

```bash
# Stop containers (keep data)
docker-compose stop

# Stop and remove containers
docker-compose down

# Stop and remove everything (including volumes)
docker-compose down -v
```

### Start Everything

```bash
# Start previously stopped containers
docker-compose start

# Fresh start
docker-compose up -d
```

### Restart

```bash
# Restart all containers
docker-compose restart

# Restart specific container
docker-compose restart vulnerable-app
docker-compose restart attacker-box
```

### Clean Up

```bash
# Remove stopped containers
docker container prune

# Remove dangling images
docker image prune

# Full cleanup (be careful!)
docker system prune -a --volumes
```

### View Status

```bash
# Show running containers
docker-compose ps

# Show all containers
docker-compose ps -a

# Detailed status
docker-compose ps --format "{{.Service}}: {{.Status}}"

# Get specific container info
docker inspect path-traversal-lab-app
```

---

## 🚀 Advanced Commands

### Rebuild Without Cache

```bash
# Rebuild all images (takes longer, but fresh build)
docker-compose build --no-cache

# Rebuild specific container
docker-compose build --no-cache vulnerable-app

# Then restart
docker-compose up -d
```

### View Container Processes

```bash
# Show processes in containers
docker-compose exec vulnerable-app ps aux
docker-compose exec attacker-box ps aux

# Monitor resources
docker stats
```

### Inspect Network

```bash
# Show networks
docker network ls

# Inspect lab-network
docker network inspect lab-network

# Test connectivity between containers
docker-compose exec attacker-box ping vulnerable-app
docker-compose exec attacker-box curl http://vulnerable-app:3000
```

### View File System

```bash
# Copy file from container
docker-compose cp vulnerable-app:/app/server.js ./server-backup.js

# List files in container
docker-compose exec vulnerable-app ls -la /app

# View file contents
docker-compose exec vulnerable-app cat /app/server.js
```

### Environment Variables

```bash
# Set environment variable
docker-compose run -e VAR_NAME=value vulnerable-app bash

# View environment
docker-compose exec vulnerable-app env
```

### Build with Build Arguments

```bash
# Build with custom Node version (if Dockerfile supports it)
docker-compose build --build-arg NODE_VERSION=18

# Rebuild with specific context
docker-compose build --progress=plain vulnerable-app
```

### Execute Tests from Container

```bash
# Run test and capture output
docker-compose exec attacker-box bash /tools/scripts/test.sh > test-results.txt

# Copy results to host
docker-compose cp attacker-box:/tools/output/results_*.log ./

# View results
cat results_*.log
```

### Interactive Development

```bash
# Open interactive shell in app container
docker-compose exec vulnerable-app bash

# Edit and reload
# (Requires code to support hot reload)

# Or rebuild and restart
docker-compose build vulnerable-app
docker-compose up -d vulnerable-app
```

---

## 📊 Useful One-Liners

```bash
# Check everything at once
docker-compose ps && docker-compose logs && curl http://localhost:3000/info

# Full reset and rebuild
docker-compose down -v && docker-compose build --no-cache && docker-compose up -d && sleep 10 && echo "✅ Ready!"

# Test vulnerability
curl "http://localhost:3000/download?file=../sensitive/credentials.txt" | jq '.'

# Run interactive menu
docker-compose exec attacker-box bash /tools/scripts/attack.sh

# View all project files
tree path-traversal-lab/ -I 'node_modules|.git'

# Generate summary
echo "=== Status ===" && docker-compose ps && echo "" && echo "=== Test ===" && curl http://localhost:3000/info | jq '.endpoints'

# Full clean and start
for container in $(docker ps -a --format "{{.Names}}" | grep path-traversal); do docker rm -f $container; done && docker-compose up -d
```

---

## 📞 Getting Help

### Check Logs

```bash
# Comprehensive logging
docker-compose logs --timestamps --tail=100 vulnerable-app

# Search for errors
docker-compose logs | grep -i error

# Save logs to file
docker-compose logs > lab-logs.txt
```

### Verify Setup

```bash
# Run verification script
./verify.sh

# Manual checks
echo "Docker:" && docker --version
echo "Docker Compose:" && docker-compose --version
echo "Containers:" && docker-compose ps
echo "API:" && curl -s http://localhost:3000/info | jq '.lab'
```

### Report Issues

```bash
# Collect diagnostic information
echo "=== Environment ===" > diagnostics.txt
uname -a >> diagnostics.txt
docker --version >> diagnostics.txt
docker-compose --version >> diagnostics.txt
echo "" >> diagnostics.txt
echo "=== Containers ===" >> diagnostics.txt
docker-compose ps >> diagnostics.txt
echo "" >> diagnostics.txt
echo "=== Logs ===" >> diagnostics.txt
docker-compose logs >> diagnostics.txt

# Show diagnostics
cat diagnostics.txt
```

---

## ✨ Quick Reference Card

```
┌─────────────────────────────────────────────────┐
│  QUICK REFERENCE - PATH TRAVERSAL LAB           │
├─────────────────────────────────────────────────┤
│                                                 │
│ SETUP:                                          │
│   ./setup.sh                                    │
│                                                 │
│ WEB INTERFACE:                                  │
│   open http://localhost:3000                    │
│                                                 │
│ INTERACTIVE MENU:                               │
│   docker-compose exec attacker-box bash \       │
│     /tools/scripts/attack.sh                    │
│                                                 │
│ VERIFY INSTALLATION:                            │
│   ./verify.sh                                   │
│                                                 │
│ VIEW LOGS:                                      │
│   docker-compose logs -f                        │
│                                                 │
│ STOP ALL:                                       │
│   docker-compose down                           │
│                                                 │
│ RESTART ALL:                                    │
│   docker-compose up -d                          │
│                                                 │
│ RESET EVERYTHING:                               │
│   docker-compose down -v &&                     │
│   docker-compose up -d                          │
│                                                 │
└─────────────────────────────────────────────────┘
```

---

**Total Commands Available**: 150+
**Setup Time**: 5-10 minutes
**Difficulty**: Beginner-friendly
**Status**: ✅ Production Ready

Happy Learning! 🎓
