# 🏗️ Path Traversal Lab - Architecture & Diagrams

## System Architecture

```
┌─────────────────────────────────────────────────────────────────────┐
│                     Your Local Machine (macOS/Linux/Windows)        │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│  ┌──────────────────────────────────────────────────────────────┐  │
│  │                   Web Browser                                │  │
│  │  http://localhost:3000                                       │  │
│  │  ✓ Interactive Learning Interface                           │  │
│  │  ✓ Real-time Attack Testing                                 │  │
│  │  ✓ Code Examples                                            │  │
│  └───────────────────┬──────────────────────────────────────────┘  │
│                      │                                              │
│                      │ HTTP/REST                                    │
│                      │ Port 3000                                    │
│                      │                                              │
│  ┌───────────────────▼──────────────────────────────────────────┐  │
│  │               Docker Engine (Daemon)                          │  │
│  │  ┌─────────────────────────────────────────────────────────┐│  │
│  │  │         Docker Compose Network: lab-network            ││  │
│  │  │  Bridge Driver - Isolated Container Communication      ││  │
│  │  │                                                         ││  │
│  │  │  ┌───────────────────────┐  ┌──────────────────────┐   ││  │
│  │  │  │  vulnerable-app       │  │   attacker-box       │   ││  │
│  │  │  │  (Container 1)        │  │   (Container 2)      │   ││  │
│  │  │  │                       │  │                      │   ││  │
│  │  │  │ ┌─────────────────┐   │  │ ┌──────────────────┐ │   ││  │
│  │  │  │ │ Node.js v18     │   │  │ │ Alpine Linux     │ │   ││  │
│  │  │  │ │ + Express.js    │   │  │ │ + Tools          │ │   ││  │
│  │  │  │ └─────────────────┘   │  │ │ ├─ curl          │ │   ││  │
│  │  │  │                       │  │ │ ├─ wget          │ │   ││  │
│  │  │  │ Port: 3000 (internal) │  │ │ ├─ jq            │ │   ││  │
│  │  │  │ Port: 3000 (exposed)  │  │ │ ├─ bash          │ │   ││  │
│  │  │  │                       │  │ │ └─ netcat        │ │   ││  │
│  │  │  │ Files:                │  │ │                  │ │   ││  │
│  │  │  │ ├─ public/           │  │ │ Scripts:         │ │   ││  │
│  │  │  │ │  ├─ index.html     │  │ │ ├─ attack.sh     │ │   ││  │
│  │  │  │ │  └─ welcome.txt    │  │ │ ├─ learn.sh      │ │   ││  │
│  │  │  │ ├─ sensitive/        │  │ │ └─ test.sh       │ │   ││  │
│  │  │  │ │  └─ credentials.txt│  │ │                  │ │   ││  │
│  │  │  │ └─ server.js         │  │ │ Mount:           │ │   ││  │
│  │  │  │    (Vulnerable code) │  │ │ /tools/output/   │ │   ││  │
│  │  │  │                       │  │ │                  │ │   ││  │
│  │  │  │ State: Healthy ✅     │  │ │ State: Running ✅ │ │   ││  │
│  │  │  └───────────────────────┘  │ └──────────────────┘ │   ││  │
│  │  │         ▲                           ▲                │   ││  │
│  │  │         │ Service Name: vulnerable-app              │   ││  │
│  │  │         │ Service Name: attacker-box                │   ││  │
│  │  │                                                     ││  │
│  │  │  Both containers can communicate via service names: ││  │
│  │  │  • vulnerable-app:3000 (from attacker-box)          ││  │
│  │  └─────────────────────────────────────────────────────┘│  │
│  └──────────────────────────────────────────────────────────────┘  │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

## Data Flow Diagram

### 1. Learning Path

```
Start
  │
  ├─► Read Documentation (README.md)
  │
  ├─► Open Web Interface (http://localhost:3000)
  │     │
  │     ├─► Learn "What is Path Traversal?"
  │     │
  │     ├─► Try Vulnerable Endpoint
  │     │     • Click "Read: welcome.txt" ✅ Works
  │     │     • Click "Attack: credentials.txt" ✅ Gets accessed
  │     │
  │     ├─► Try Secure Endpoint
  │     │     • Click "Read: welcome.txt" ✅ Works
  │     │     • Click "Attack: credentials.txt" ❌ Blocked
  │     │
  │     └─► Study "How to Fix Path Traversal"
  │
  ├─► Run Terminal-Based Learning
  │     └─► docker-compose exec attacker-box bash /tools/scripts/learn.sh
  │
  ├─► Interactive Attack Menu
  │     └─► docker-compose exec attacker-box bash /tools/scripts/attack.sh
  │           ├─ Test public file (works)
  │           ├─ Path traversal attack (works)
  │           ├─ Compare endpoints
  │           ├─ Generate report
  │           └─ Custom tests
  │
  └─► Master the Concept ✅
```

### 2. Vulnerable Endpoint Request Flow

```
Browser/Client
    │
    │ GET /download?file=../sensitive/credentials.txt
    │
    ▼
┌─────────────────────────────────────────────┐
│ Express.js GET Handler                      │
│                                             │
│ 1. Receive: filename = "../sensitive/..."  │
│ 2. NO VALIDATION ❌                         │
│ 3. path.join(BASE_DIR, filename)           │
│    = /app/public/../sensitive/...           │
│ 4. ❌ Vulnerable: No startsWith() check    │
│                                             │
└────────────────────┬────────────────────────┘
                     │
                     ▼
              File System Access
              /app/sensitive/credentials.txt
                     │
                     ▼
           ✅ File contents returned
              (SECURITY BREACH!)
```

### 3. Secure Endpoint Request Flow

```
Browser/Client
    │
    │ GET /download-safe?file=../sensitive/credentials.txt
    │
    ▼
┌─────────────────────────────────────────────┐
│ Express.js GET Handler (Secure)             │
│                                             │
│ 1. Receive: filename = "../sensitive/..."  │
│ 2. Normalize: path.normalize(...)          │
│    = /app/public/../sensitive/...           │
│    = /app/sensitive/...                     │
│ 3. ✅ Validate: filepath.startsWith(BASE)? │
│    BASE_DIR = /app/public                   │
│    filepath = /app/sensitive/...            │
│    /app/sensitive/ starts with /app/public? │
│    NO! ❌                                   │
│ 4. Return: 403 Forbidden                    │
│    { error: "Access denied" }               │
│                                             │
└────────────────────┬────────────────────────┘
                     │
                     ▼
           ❌ Access Denied
              (SECURITY PROTECTED!)
```

## File Directory Structure

```
path-traversal-lab/
│
├── 📄 README.md                    # Complete documentation
├── 📄 QUICKSTART.md                # Installation & quick commands
├── 📄 ARCHITECTURE.md              # This file
├── 📄 docker-compose.yml           # Service orchestration
├── 📄 .gitignore                   # Git ignore rules
├── 🔧 setup.sh                     # Automated setup script
│
├── 📁 app/                         # Vulnerable Web Application
│   ├── 🐳 Dockerfile               # Container definition
│   ├── 📄 package.json             # Node.js dependencies
│   ├── 🔴 server.js                # Main Express app (VULNERABLE CODE)
│   │                               #
│   │   Endpoints:                  #
│   │   • GET / ............................ Index page
│   │   • GET /download ................... VULNERABLE
│   │   • GET /download-safe ............. SECURE
│   │   • GET /info ....................... API docs
│   │
│   ├── 📁 public/                  # Legitimate public files
│   │   ├── 📄 index.html           # Interactive learning interface
│   │   └── 📄 welcome.txt          # Sample public file
│   │
│   └── 📁 sensitive/               # Protected files (for learning)
│       └── 📄 credentials.txt      # Demo credentials file
│
├── 📁 attacker/                    # Attacker Environment & Tools
│   ├── 🐳 Dockerfile               # Alpine Linux with tools
│   │
│   ├── 📁 scripts/
│   │   ├── 🔧 attack.sh            # Interactive attack menu
│   │   ├── 📚 learn.sh             # Educational quick reference
│   │   └── 🧪 test.sh              # Automated testing
│   │
│   └── 📁 output/
│       └── 📄 results_*.log        # Test results (generated)
│
└── 📁 .github/                     # (Optional) GitHub workflows
    └── workflows/
        └── 🔄 ci.yml               # CI/CD pipeline (optional)
```

## Container Communication

### DNS Resolution within Network

```
From attacker-box container:

curl http://vulnerable-app:3000/info

  │
  ▼
┌────────────────────────────────────────┐
│ Docker's Embedded DNS Server           │
│ (127.0.0.11:53)                        │
│                                        │
│ Query: vulnerable-app                  │
│   ↓                                    │
│ Lookup in lab-network                  │
│   ↓                                    │
│ Found: IP Address 172.xx.0.2          │
└────────────────────────────────────────┘
  │
  ▼
curl http://172.xx.0.2:3000/info  ✅ Success
```

## Vulnerability Flow Diagram

### Attack Path

```
┌─────────────────────────────────────────────────────────────────┐
│                  STEP-BY-STEP ATTACK FLOW                       │
└─────────────────────────────────────────────────────────────────┘

Step 1: Normal Access
├─ Request: /download?file=public/welcome.txt
├─ Expected: /app/public/welcome.txt
└─ Result: ✅ File accessed successfully

Step 2: Recognize the Pattern
├─ Observation: Server accepts file parameter
├─ Question: Can I access other directories?
└─ Idea: Try "../" to go up directories

Step 3: Test Path Traversal
├─ Request: /download?file=../sensitive/credentials.txt
├─ Logic:
│   • Start: /app/public
│   • Add: ../sensitive/credentials.txt
│   • Result: /app/public/../sensitive/credentials.txt
│   • Resolve: /app/sensitive/credentials.txt
└─ Result: ✅ Success! Accessed protected file

Step 4: Escalate Attack
├─ Request: /download?file=../../etc/hostname
├─ Logic:
│   • Start: /app/public
│   • Add: ../../etc/hostname
│   • Result: /app/public/../../etc/hostname
│   • Resolve: /etc/hostname (system file!)
└─ Result: ✅ Can read system files!

Step 5: Try Secure Endpoint
├─ Request: /download-safe?file=../sensitive/credentials.txt
├─ Logic:
│   • Normalize path to: /app/sensitive/credentials.txt
│   • Validate: Is /app/sensitive/ in /app/public/?
│   • Result: NO! ❌
│   • Return: 403 Access Denied
└─ Result: ❌ Attack blocked!
```

## Security Layers

```
┌────────────────────────────────────────────────────┐
│           Security Implementation Layers           │
├────────────────────────────────────────────────────┤
│                                                    │
│ Layer 1: Environment Isolation                    │
│   • Docker containers are isolated                │
│   • Cannot access host machine files              │
│   • Network isolated to lab-network               │
│   ✅ Risk: MINIMAL                                │
│                                                    │
│ Layer 2: File System Boundaries                   │
│   • Public files in /app/public/                  │
│   • Sensitive files in /app/sensitive/            │
│   • Both within container only                    │
│   ✅ Risk: CONTAINED                              │
│                                                    │
│ Layer 3: Fake Credentials                         │
│   • No real passwords shown                       │
│   • Demo/learning data only                       │
│   • Cannot be used anywhere                       │
│   ✅ Risk: NO REAL DAMAGE                         │
│                                                    │
│ Layer 4: Read-Only Mounts (Optional)              │
│   • Could mount sensitive files read-only         │
│   • Prevents any modifications                    │
│   ✅ Risk: ZERO MODIFICATION                      │
│                                                    │
└────────────────────────────────────────────────────┘

Result: ✅✅✅ SAFE FOR LEARNING
```

## Lesson Progression

```
┌─────────────────────────────────────────────────────┐
│         Cybersecurity Learning Progression          │
└─────────────────────────────────────────────────────┘

Beginner Level ▼ (THIS LAB)
    ├─ What is path traversal?
    ├─ How do attackers exploit it?
    ├─ Why is it dangerous?
    └─ How to fix it?

Intermediate Level ▼
    ├─ Local File Inclusion (LFI)
    ├─ Remote File Inclusion (RFI)
    ├─ Code injection variations
    └─ Encoding bypass techniques

Advanced Level ▼
    ├─ Remote Code Execution (RCE)
    ├─ Defense evasion
    ├─ Exploit chain combinations
    └─ Bug bounty hunting

Expert Level ▼
    ├─ Vulnerability research
    ├─ Zero-day discovery
    ├─ Security architecture
    └─ Penetration testing
```

## Performance & Resource Usage

```
┌──────────────────────────────────────────────────┐
│      Container Resource Requirements             │
├──────────────────────────────────────────────────┤
│                                                  │
│ vulnerable-app:                                  │
│   • Base Image: node:18-alpine (180 MB)         │
│   • Runtime RAM: ~50-100 MB                     │
│   • Disk: ~200 MB                               │
│   • CPU: Minimal (idle)                         │
│                                                  │
│ attacker-box:                                    │
│   • Base Image: alpine:latest (7 MB)            │
│   • Runtime RAM: ~10-20 MB                      │
│   • Disk: ~15 MB                                │
│   • CPU: Minimal (idle)                         │
│                                                  │
│ Total:                                           │
│   • ~450 MB disk space                          │
│   • ~150 MB RAM when running                    │
│   • Very lightweight! ✅                         │
│                                                  │
└──────────────────────────────────────────────────┘
```

---

**This architecture ensures:**
- ✅ Safe, isolated learning environment
- ✅ Realistic web vulnerability demonstration
- ✅ Easy to understand for beginners
- ✅ Reproducible across all machines
- ✅ No risk to actual systems or data
