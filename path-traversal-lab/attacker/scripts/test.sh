#!/bin/bash

# Simple automated attack test
# Runs through common path traversal attacks

TARGET="${TARGET_URL:-http://vulnerable-app:3000}"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
LOG_FILE="/tools/output/results_${TIMESTAMP}.log"

echo "Path Traversal Lab - Automated Test Results" > "$LOG_FILE"
echo "Generated: $(date)" >> "$LOG_FILE"
echo "Target: $TARGET" >> "$LOG_FILE"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" >> "$LOG_FILE"
echo "" >> "$LOG_FILE"

echo "⏳ Running automated tests..."
echo ""

# Wait for target to be ready
echo "Waiting for target to be ready..."
for i in {1..30}; do
    if curl -s -o /dev/null -w "%{http_code}" "$TARGET/info" | grep -q "200"; then
        echo "✅ Target is ready!"
        break
    fi
    echo "⏳ Attempt $i/30..."
    sleep 1
done

# Test 1
echo ""
echo "Test 1: Public File Access"
echo "Test 1: Public File Access" >> "$LOG_FILE"
curl -s "$TARGET/download?file=public/welcome.txt" >> "$LOG_FILE"
echo "" >> "$LOG_FILE"

# Test 2
echo "Test 2: Path Traversal Attack"
echo "Test 2: Path Traversal Attack - ../sensitive/credentials.txt" >> "$LOG_FILE"
curl -s "$TARGET/download?file=../sensitive/credentials.txt" >> "$LOG_FILE"
echo "" >> "$LOG_FILE"

# Test 3
echo "Test 3: Protected Endpoint"
echo "Test 3: Protected Endpoint - Same attack blocked" >> "$LOG_FILE"
curl -s "$TARGET/download-safe?file=../sensitive/credentials.txt" >> "$LOG_FILE"
echo "" >> "$LOG_FILE"

echo "✅ Tests completed!"
echo "📄 Results saved to: $LOG_FILE"
echo ""
echo "Results Preview:"
tail -20 "$LOG_FILE"
