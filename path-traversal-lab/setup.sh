#!/bin/bash

# Installation and Quick Start Guide for Path Traversal Lab
# This script automates the setup process

set -e  # Exit on error

echo "╔════════════════════════════════════════════════════════════╗"
echo "║    Path Traversal Lab - Installation & Setup Script        ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Check prerequisites
check_prerequisites() {
    echo -e "${BLUE}🔍 Checking prerequisites...${NC}"
    echo ""
    
    # Check Docker
    if ! command -v docker &> /dev/null; then
        echo -e "${RED}❌ Docker is not installed${NC}"
        echo "Please install Docker from: https://docs.docker.com/get-docker/"
        exit 1
    fi
    echo -e "${GREEN}✅ Docker found${NC}: $(docker --version)"
    
    # Check Docker Compose
    if ! command -v docker-compose &> /dev/null; then
        echo -e "${RED}❌ Docker Compose is not installed${NC}"
        echo "Please install Docker Compose from: https://docs.docker.com/compose/install/"
        exit 1
    fi
    echo -e "${GREEN}✅ Docker Compose found${NC}: $(docker-compose --version)"
    
    echo ""
}

# Check if Docker daemon is running
check_docker_daemon() {
    echo -e "${BLUE}🔍 Checking Docker daemon...${NC}"
    if ! docker info &> /dev/null; then
        echo -e "${RED}❌ Docker daemon is not running${NC}"
        echo ""
        echo -e "${YELLOW}💡 To start Docker on macOS:${NC}"
        echo "  1. Open Docker.app from Applications"
        echo "  2. Or run: open /Applications/Docker.app"
        echo ""
        echo -e "${YELLOW}💡 To start Docker on Linux:${NC}"
        echo "  sudo systemctl start docker"
        echo ""
        echo "After starting Docker, run this script again."
        exit 1
    fi
    echo -e "${GREEN}✅ Docker daemon is running${NC}"
    echo ""
}

# Setup function
setup_lab() {
    echo -e "${BLUE}🚀 Setting up Path Traversal Lab...${NC}"
    echo ""
    
    # Get project directory
    SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    PROJECT_DIR="$SCRIPT_DIR"
    
    echo -e "${GREEN}📁 Project directory: $PROJECT_DIR${NC}"
    cd "$PROJECT_DIR"
    
    # Build containers
    echo ""
    echo -e "${BLUE}🔨 Building Docker containers...${NC}"
    echo "(This may take a few minutes on first run)"
    echo ""
    docker-compose build
    
    echo ""
    echo -e "${GREEN}✅ Containers built successfully${NC}"
    echo ""
}

# Start containers
start_containers() {
    echo -e "${BLUE}🚀 Starting containers...${NC}"
    docker-compose up -d
    
    echo ""
    echo -e "${GREEN}✅ Containers started${NC}"
    echo ""
    
    # Show status
    echo -e "${BLUE}📊 Container Status:${NC}"
    docker-compose ps
    echo ""
}

# Wait for app to be ready
wait_for_app() {
    echo -e "${BLUE}⏳ Waiting for application to be ready...${NC}"
    
    for i in {1..30}; do
        if curl -s http://localhost:3000/info > /dev/null 2>&1; then
            echo -e "${GREEN}✅ Application is ready!${NC}"
            return 0
        fi
        echo "  Attempt $i/30..."
        sleep 1
    done
    
    echo -e "${YELLOW}⚠️  Application startup timeout${NC}"
    echo "The app may still be starting. Check logs with:"
    echo "  docker-compose logs vulnerable-app"
    return 1
}

# Show next steps
show_next_steps() {
    echo ""
    echo "╔════════════════════════════════════════════════════════════╗"
    echo "║              🎉 Setup Complete! Ready to Learn             ║"
    echo "╚════════════════════════════════════════════════════════════╝"
    echo ""
    
    echo -e "${GREEN}✨ What's Next?${NC}"
    echo ""
    
    echo "1️⃣  ${BLUE}Open the Interactive Lab${NC}"
    echo "   Visit: http://localhost:3000"
    echo "   Your browser should load the learning interface"
    echo ""
    
    echo "2️⃣  ${BLUE}Run Interactive Attacks${NC}"
    echo "   docker-compose exec attacker-box bash /tools/scripts/attack.sh"
    echo ""
    
    echo "3️⃣  ${BLUE}View Educational Guide${NC}"
    echo "   docker-compose exec attacker-box bash /tools/scripts/learn.sh"
    echo ""
    
    echo "4️⃣  ${BLUE}Run Automated Tests${NC}"
    echo "   docker-compose exec attacker-box bash /tools/scripts/test.sh"
    echo ""
    
    echo "5️⃣  ${BLUE}Access Attacker Shell${NC}"
    echo "   docker-compose exec attacker-box bash"
    echo ""
    
    echo -e "${YELLOW}📚 Useful Commands:${NC}"
    echo ""
    
    echo "View logs:"
    echo "  docker-compose logs -f vulnerable-app"
    echo ""
    
    echo "Stop containers:"
    echo "  docker-compose down"
    echo ""
    
    echo "Reset everything:"
    echo "  docker-compose down -v && docker-compose up -d"
    echo ""
    
    echo "Direct API testing:"
    echo "  curl 'http://localhost:3000/download?file=../sensitive/credentials.txt'"
    echo ""
    
    echo -e "${YELLOW}📖 Read the README for detailed information:${NC}"
    echo "  cat README.md"
    echo ""
}

# Main execution
main() {
    check_prerequisites
    check_docker_daemon
    setup_lab
    start_containers
    
    if wait_for_app; then
        show_next_steps
    else
        echo ""
        echo -e "${YELLOW}⚠️  Note:${NC} The app is still starting. Wait a moment and try:"
        echo "  open http://localhost:3000"
        echo ""
    fi
}

# Run main
main
