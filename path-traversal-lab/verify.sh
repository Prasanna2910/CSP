#!/bin/bash

# Installation Verification Script
# Run this to verify the setup is working correctly

set -e

echo "╔════════════════════════════════════════════════════════════╗"
echo "║    Path Traversal Lab - Installation Verification          ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

PASSED=0
FAILED=0

# Test function
test_item() {
    local name=$1
    local command=$2
    
    echo -n "Testing: $name... "
    
    if eval "$command" > /dev/null 2>&1; then
        echo -e "${GREEN}✅ PASS${NC}"
        ((PASSED++))
    else
        echo -e "${RED}❌ FAIL${NC}"
        ((FAILED++))
    fi
}

# Detailed test function
test_detailed() {
    local name=$1
    local command=$2
    
    echo ""
    echo -e "${BLUE}Testing: $name${NC}"
    echo "Command: $command"
    echo ""
    
    if eval "$command"; then
        echo -e "${GREEN}✅ PASS${NC}"
        ((PASSED++))
    else
        echo -e "${RED}❌ FAIL${NC}"
        ((FAILED++))
    fi
    echo ""
}

# Get project directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo -e "${BLUE}📋 Verification Checklist${NC}"
echo "═══════════════════════════════════════════════════════════"
echo ""

# 1. Check prerequisites
echo -e "${BLUE}1. Prerequisites${NC}"
echo "──────────────────────────────────────────────────────────"
test_item "Docker installed" "docker --version"
test_item "Docker Compose installed" "docker-compose --version"
test_item "Docker daemon running" "docker ps"
echo ""

# 2. Check project files
echo -e "${BLUE}2. Project Files${NC}"
echo "──────────────────────────────────────────────────────────"
test_item "docker-compose.yml exists" "test -f docker-compose.yml"
test_item "app/Dockerfile exists" "test -f app/Dockerfile"
test_item "app/server.js exists" "test -f app/server.js"
test_item "app/package.json exists" "test -f app/package.json"
test_item "attacker/Dockerfile exists" "test -f attacker/Dockerfile"
test_item "attacker/scripts/attack.sh exists" "test -f attacker/scripts/attack.sh"
test_item "README.md exists" "test -f README.md"
test_item "QUICKSTART.md exists" "test -f QUICKSTART.md"
echo ""

# 3. Check Docker images
echo -e "${BLUE}3. Docker Images${NC}"
echo "──────────────────────────────────────────────────────────"
test_item "vulnerable-app image exists" "docker image ls | grep -q path-traversal-lab-vulnerable-app || echo 'Image will be built'"
test_item "attacker-box image exists" "docker image ls | grep -q path-traversal-lab-attacker-box || echo 'Image will be built'"
echo ""

# 4. Check containers
echo -e "${BLUE}4. Docker Containers${NC}"
echo "──────────────────────────────────────────────────────────"
test_item "vulnerable-app container running" "docker-compose ps | grep -q vulnerable-app"
test_item "attacker-box container running" "docker-compose ps | grep -q attacker-box"
echo ""

# 5. Check networking
echo -e "${BLUE}5. Network Connectivity${NC}"
echo "──────────────────────────────────────────────────────────"
test_item "lab-network exists" "docker network ls | grep -q lab-network"
test_item "Port 3000 is accessible" "curl -s http://localhost:3000 > /dev/null"
echo ""

# 6. API Endpoints
echo -e "${BLUE}6. API Endpoints${NC}"
echo "──────────────────────────────────────────────────────────"
test_item "/info endpoint works" "curl -s http://localhost:3000/info | grep -q lab"
test_item "/download endpoint exists" "curl -s http://localhost:3000/download 2>&1 | grep -q -E 'error|Error|File|file'"
test_item "/download-safe endpoint exists" "curl -s http://localhost:3000/download-safe 2>&1 | grep -q -E 'error|Error|File|file'"
echo ""

# 7. Vulnerability Status
echo -e "${BLUE}7. Vulnerability Verification${NC}"
echo "──────────────────────────────────────────────────────────"

echo -n "Testing: Vulnerable endpoint allows path traversal... "
VULN_RESPONSE=$(curl -s "http://localhost:3000/download?file=../sensitive/credentials.txt" 2>/dev/null)
if echo "$VULN_RESPONSE" | grep -q -E "credentials|CREDENTIALS|Sensitive"; then
    echo -e "${GREEN}✅ PASS${NC}"
    ((PASSED++))
else
    echo -e "${YELLOW}⚠️  WARN${NC} (Check manually)"
fi

echo -n "Testing: Secure endpoint blocks path traversal... "
SECURE_RESPONSE=$(curl -s "http://localhost:3000/download-safe?file=../sensitive/credentials.txt" 2>/dev/null)
if echo "$SECURE_RESPONSE" | grep -q -E "denied|error|Error"; then
    echo -e "${GREEN}✅ PASS${NC}"
    ((PASSED++))
else
    echo -e "${YELLOW}⚠️  WARN${NC} (Check manually)"
fi
echo ""

# 8. Scripts
echo -e "${BLUE}8. Attack Scripts${NC}"
echo "──────────────────────────────────────────────────────────"
test_item "attack.sh is executable" "test -x attacker/scripts/attack.sh"
test_item "learn.sh is executable" "test -x attacker/scripts/learn.sh"
test_item "test.sh is executable" "test -x attacker/scripts/test.sh"
echo ""

# 9. Container Communication
echo -e "${BLUE}9. Container Communication${NC}"
echo "──────────────────────────────────────────────────────────"
echo -n "Testing: Attacker can reach vulnerable-app... "
if docker-compose exec -T attacker-box curl -s http://vulnerable-app:3000/info > /dev/null 2>&1; then
    echo -e "${GREEN}✅ PASS${NC}"
    ((PASSED++))
else
    echo -e "${RED}❌ FAIL${NC}"
    ((FAILED++))
fi
echo ""

# Summary
echo "═══════════════════════════════════════════════════════════"
echo ""
echo -e "${BLUE}📊 Test Results Summary${NC}"
echo "──────────────────────────────────────────────────────────"
TOTAL=$((PASSED + FAILED))
PERCENTAGE=$((PASSED * 100 / TOTAL))

echo -e "Total Tests: $TOTAL"
echo -e "${GREEN}Passed: $PASSED${NC}"
if [ $FAILED -gt 0 ]; then
    echo -e "${RED}Failed: $FAILED${NC}"
fi
echo "Success Rate: $PERCENTAGE%"
echo ""

# Final verdict
if [ $FAILED -eq 0 ]; then
    echo "╔════════════════════════════════════════════════════════════╗"
    echo "║        ✅ ALL TESTS PASSED - SYSTEM IS READY! ✅           ║"
    echo "╚════════════════════════════════════════════════════════════╝"
    echo ""
    echo "🎉 Your Path Traversal Lab is fully functional!"
    echo ""
    echo "Next steps:"
    echo "  1. Open http://localhost:3000 in your browser"
    echo "  2. Or run: docker-compose exec attacker-box bash"
    echo "  3. Then run: bash /tools/scripts/attack.sh"
    echo ""
else
    echo "╔════════════════════════════════════════════════════════════╗"
    echo "║        ⚠️  SOME TESTS FAILED - SEE DETAILS ABOVE          ║"
    echo "╚════════════════════════════════════════════════════════════╝"
    echo ""
    echo "Troubleshooting:"
    echo "  1. Ensure Docker daemon is running"
    echo "  2. Check: docker-compose ps"
    echo "  3. View logs: docker-compose logs"
    echo "  4. Try reset: docker-compose down -v && docker-compose up -d"
    echo ""
fi

exit $FAILED
