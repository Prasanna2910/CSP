# 🎓 Path Traversal Attack Learning Lab

A safe, Docker-based cybersecurity learning environment that teaches **Path Traversal (Directory Traversal)** vulnerabilities - one of the most fundamental web security concepts.

## 📚 What You'll Learn

### Concept: Path Traversal Attack

**Path Traversal** (also called Directory Traversal) is a web vulnerability that allows attackers to access files and directories outside the intended directory structure on a web server. Attackers exploit this by using special path characters like `../` (dot-dot-slash) to navigate the file system.

### Why It Matters

- **Real-world impact**: Attackers can read configuration files, database credentials, private user data, or even system files
- **Common vulnerability**: Often found in file download/upload features
- **OWASP Top 10**: Part of A01:2021 - Broken Access Control
- **CWE-22**: Improper Limitation of a Pathname to a Restricted Directory
- **Easy to exploit**: Can be done with a simple URL modification

### Example Attack

```
Normal request:
  /download?file=welcome.txt
  → Server serves: /app/public/welcome.txt ✅

Malicious request:
  /download?file=../sensitive/credentials.txt
  → Server serves: /app/sensitive/credentials.txt ❌ VULNERABLE!
```

---

## 🏗️ Architecture

### Container Overview

```
┌─────────────────────────────────────────────────────┐
│           Docker Compose Network                    │
├──────────────────────┬──────────────────────────────┤
│                      │                              │
│  📱 Web Browser      │  🖥️ Your Machine           │
│  localhost:3000      │  (SSH into containers)      │
│        │             │                              │
└────────┼─────────────┴──────────────────────────────┘
         │
         ▼
┌─────────────────────────────────────────────────────┐
│            lab-network (Docker Bridge)              │
├──────────────────────┬──────────────────────────────┤
│                      │                              │
│ 🟦 vulnerable-app   │  🔴 attacker-box           │
│                      │                              │
│ Node.js + Express    │  Alpine Linux + Tools       │
│ Port: 3000           │  - curl, wget, jq           │
│                      │  - Attack scripts           │
│ Contains:            │  - Learning guides          │
│ • Public files       │  - Test automation          │
│ • Sensitive files    │                              │
│ (for learning)       │  Runs testing tools &       │
│                      │  attack scripts             │
│                      │                              │
└──────────────────────┴──────────────────────────────┘
```

### Component Details

#### 1. **vulnerable-app Container** (Node.js/Express)

The intentionally vulnerable web application:

- **Vulnerable Endpoint**: `/download?file=<filename>`
  - ❌ NO path validation
  - Accessible files: `/app/public/*` and `/app/sensitive/*`
  - Demonstrates the vulnerability

- **Secure Endpoint**: `/download-safe?file=<filename>`
  - ✅ WITH path traversal protection
  - Uses path normalization and validation
  - Shows the secure implementation

- **Info Endpoint**: `/info`
  - Returns API documentation
  - Lists available endpoints and examples

- **Public Files**: `/app/public/`
  - Legitimate files meant to be served
  - `welcome.txt` - Sample public file

- **Sensitive Files**: `/app/sensitive/`
  - Credentials demo file (fake data for learning)
  - Inaccessible if security is properly implemented
  - Accessible only through path traversal in vulnerable endpoint

#### 2. **attacker-box Container** (Alpine Linux)

Testing and attack environment with pre-installed tools:

- **Tools Included**:
  - `curl` - Make HTTP requests
  - `wget` - Download files
  - `jq` - JSON processing
  - `bash` - Shell scripting
  - `netcat` - Network diagnostics

- **Scripts**:
  - `attack.sh` - Interactive attack toolkit
  - `learn.sh` - Educational guide
  - `test.sh` - Automated test runner

---

## 🚀 Quick Start

### Prerequisites

- **Docker**: [Install Docker](https://docs.docker.com/get-docker/)
- **Docker Compose**: Usually included with Docker Desktop
- **Git** (optional, for cloning)

### Installation & Setup

#### Option 1: Clone and Run

```bash
# Clone the repository
git clone <your-repo-url>
cd path-traversal-lab

# Start the containers
docker-compose up -d

# Wait 5-10 seconds for containers to start
sleep 5

# Verify containers are running
docker-compose ps
```

#### Option 2: Manual Setup

```bash
# 1. Navigate to project directory
cd path-traversal-lab

# 2. Build containers
docker-compose build

# 3. Start containers
docker-compose up -d

# 4. Check status
docker-compose logs -f
```

### After Starting

```bash
# 1. Open your browser to the learning interface
#    Visit: http://localhost:3000

# 2. Use the interactive interface to learn and perform attacks

# 3. OR access attacker container shell
docker-compose exec attacker-box bash

# Inside the container, run scripts:
bash /tools/scripts/learn.sh      # Educational guide
bash /tools/scripts/attack.sh     # Interactive attacks
bash /tools/scripts/test.sh       # Run tests
```

---

## 🎯 How to Use

### Method 1: Web Browser (Easiest)

1. Open: `http://localhost:3000`
2. Follow the interactive guide
3. Click buttons to test vulnerable vs. secure endpoints
4. See real-time results of your attacks

### Method 2: Command Line (From Attacker Container)

```bash
# Enter the attacker container
docker-compose exec attacker-box bash

# Run the interactive toolkit
bash /tools/scripts/attack.sh

# Follow the menu to:
# 1. Test public file access (safe)
# 2. Perform path traversal attack
# 3. Test system file access
# 4. Compare vulnerable vs secure endpoints
# 5. Generate attack reports
```

### Method 3: Direct cURL Requests

```bash
# From your machine (if containers are running)

# Vulnerable - Try path traversal
curl "http://localhost:3000/download?file=../sensitive/credentials.txt"

# Secure - Same attack blocked
curl "http://localhost:3000/download-safe?file=../sensitive/credentials.txt"

# Get API info
curl "http://localhost:3000/info"
```

---

## 📖 Learning Path

### Step 1: Understand the Concept
- Read "What is Path Traversal?" section in the web interface
- Run `learn.sh` for quick reference guide

### Step 2: See the Vulnerability
- In browser: Click "Read: welcome.txt" (this works)
- This shows normal file access

### Step 3: Exploit It
- In browser: Click "Attack: Read credentials.txt"
- Observe that it's accessible through path traversal
- See the file contents

### Step 4: Understand Why It's Dangerous
- The sensitive file should NOT be accessible
- It's outside the public directory
- Demonstrating: unvalidated input leads to security breach

### Step 5: Learn the Fix
- Test the "Secure Endpoint" tab
- Same attack attempt gets blocked
- Compare vulnerable vs. secure code in `app/server.js`

### Step 6: Hands-On Practice
- Modify the payload: `../../etc/hostname`
- Try different path traversal techniques
- Experiment with encoded characters

---

## 🛡️ Security Features (Why This Lab is Safe)

### 1. **Isolated Docker Network**
- Containers communicate only with each other
- Cannot access your actual file system
- Completely sandboxed environment

### 2. **Read-Only Sensitive Files**
- Sensitive files mounted as read-only in Docker
- Cannot be modified even if accessed
- No data theft risk

### 3. **Fake Credentials**
- All credentials shown are demo/fake data
- No real passwords or keys exposed
- Cannot be used anywhere

### 4. **Limited File Access**
- Only Node.js files in `/app` can be accessed
- System files (`/etc/`, `/root/`, etc.) are outside Docker
- Natural filesystem boundaries

### 5. **Self-Contained**
- Everything runs locally on your machine
- No external network calls
- No sensitive data uploaded anywhere

### 6. **Reproducible Environment**
- Consistent setup across all machines
- Same Docker images every time
- Easily reset by restarting containers

### 7. **Intentional Vulnerability**
- Vulnerability is purposefully included for learning
- Learners can safely practice exploitation
- Immediately understand how to fix it

---

## 💻 Code Examples

### Vulnerable Code (Node.js)

```javascript
// ❌ VULNERABLE - No path validation!
app.get('/download', (req, res) => {
  const filename = req.query.file;
  const filepath = path.join(BASE_DIR, filename);
  
  // No check if filepath is within BASE_DIR
  // Attacker can use ../../../ to escape!
  const fileContent = fs.readFileSync(filepath, 'utf-8');
  res.json({ content: fileContent });
});
```

**The Problem**: 
- `path.join()` doesn't validate the result
- Using `../` goes up directories
- No verification that final path is in allowed directory

### Secure Code (Node.js)

```javascript
// ✅ SECURE - Proper validation!
app.get('/download-safe', (req, res) => {
  const filename = req.query.file;
  
  // Step 1: Normalize the path (resolve .. and .)
  const filepath = path.normalize(path.join(BASE_DIR, filename));
  
  // Step 2: Verify the path is within BASE_DIR
  if (!filepath.startsWith(BASE_DIR)) {
    return res.status(403).json({ error: 'Access denied' });
  }
  
  // Step 3: Safe to read
  const fileContent = fs.readFileSync(filepath, 'utf-8');
  res.json({ content: fileContent });
});
```

**The Fix**:
1. **Path Normalization**: `path.normalize()` resolves `../` sequences
2. **Path Validation**: Verify result starts with allowed directory
3. **Reject Invalid**: Return error if outside allowed directory

---

## 🧪 Testing the Lab

### Verify Installation

```bash
# Check containers are running
docker-compose ps

# Expected output:
# NAME                         STATUS
# path-traversal-lab-app       Up (healthy)
# path-traversal-lab-attacker  Up
```

### Manual Tests

```bash
# Test 1: Vulnerable endpoint works
curl "http://localhost:3000/download?file=public/welcome.txt"
# Should return the file content

# Test 2: Path traversal succeeds on vulnerable endpoint
curl "http://localhost:3000/download?file=../sensitive/credentials.txt"
# Should return the sensitive file

# Test 3: Protected endpoint blocks attack
curl "http://localhost:3000/download-safe?file=../sensitive/credentials.txt"
# Should return error: "Access denied"

# Test 4: Web interface loads
# Visit http://localhost:3000 in browser
# Should see interactive learning interface
```

### Automated Tests

```bash
# From attacker container
docker-compose exec attacker-box bash /tools/scripts/test.sh

# Results saved to: /tools/output/results_*.log
docker-compose exec attacker-box cat /tools/output/results_*.log
```

---

## 📋 File Structure

```
path-traversal-lab/
├── docker-compose.yml          # Orchestrates both containers
├── README.md                   # This file
│
├── app/                        # Vulnerable web application
│   ├── Dockerfile              # Container definition
│   ├── package.json            # Node.js dependencies
│   ├── server.js               # Express app with vulnerability
│   ├── public/                 # Legitimate public files
│   │   ├── index.html          # Interactive learning interface
│   │   └── welcome.txt         # Sample public file
│   └── sensitive/              # Files meant to be protected
│       └── credentials.txt     # Demo credentials (for learning)
│
└── attacker/                   # Testing & attack environment
    ├── Dockerfile              # Alpine Linux with tools
    ├── output/                 # Test results
    │   └── results_*.log       # Automated test logs
    └── scripts/
        ├── attack.sh           # Interactive attack toolkit
        ├── learn.sh            # Educational quick reference
        └── test.sh             # Automated test runner
```

---

## 🔧 Troubleshooting

### Containers Won't Start

```bash
# Check Docker is running
docker --version

# Check for port conflicts (port 3000 in use)
lsof -i :3000
# Kill process if needed
kill -9 <PID>

# Rebuild containers
docker-compose down
docker-compose build --no-cache
docker-compose up -d
```

### Can't Access localhost:3000

```bash
# Check if containers are healthy
docker-compose ps

# View logs
docker-compose logs vulnerable-app

# Try accessing from container
docker-compose exec vulnerable-app curl http://localhost:3000

# Check if port is exposed
docker ps | grep path-traversal
```

### Scripts Permission Issues

```bash
# Make scripts executable
chmod +x attacker/scripts/*.sh

# Rebuild attacker container
docker-compose build --no-cache attacker-box
docker-compose up -d attacker-box
```

### Want to Reset Everything

```bash
# Stop containers
docker-compose down

# Remove data volumes
docker-compose down -v

# Clean start
docker-compose up -d
```

---

## 🎓 Learning Objectives

After completing this lab, you will be able to:

- ✅ Explain what path traversal vulnerabilities are
- ✅ Identify vulnerable code patterns in file access operations
- ✅ Perform basic path traversal attacks using `../` sequences
- ✅ Understand why input validation is critical for security
- ✅ Implement secure file access code with proper validation
- ✅ Compare vulnerable vs. secure implementations
- ✅ Write code that prevents path traversal attacks
- ✅ Apply security principles to other file operations

---

## 🔗 Related Concepts

### Similar Vulnerabilities to Study

1. **Local File Inclusion (LFI)**
   - Using path traversal to include PHP/code files
   - Can lead to remote code execution

2. **Remote File Inclusion (RFI)**
   - Including files from remote servers
   - Even more dangerous than LFI

3. **Arbitrary File Upload**
   - Uploading files with traversal names
   - `../../shell.php` during upload

4. **XML External Entity (XXE)**
   - Similar concept with XML files
   - Access to system files through XML parsing

### Relevant OWASP Resources

- [OWASP Path Traversal](https://owasp.org/www-community/attacks/Path_Traversal)
- [CWE-22: Improper Limitation of a Pathname](https://cwe.mitre.org/data/definitions/22.html)
- [OWASP Top 10 - A01:2021](https://owasp.org/Top10/A01_2021-Broken_Access_Control/)

### Practice Labs

- Try LFI after mastering this lab
- Combine with SQL injection for maximum impact (in labs only!)
- Practice input validation techniques

---

## 🚀 Advanced Usage

### Modify Vulnerable Code (Advanced)

```bash
# Edit the server code
docker-compose exec vulnerable-app vi /app/server.js

# Changes take effect if you rebuild
docker-compose build vulnerable-app
docker-compose up -d vulnerable-app
```

### View Live Logs

```bash
# Follow app logs in real-time
docker-compose logs -f vulnerable-app

# Follow attacker logs
docker-compose logs -f attacker-box
```

### Custom Attacks

```bash
# Interactive mode in attacker container
docker-compose exec attacker-box bash

# Try custom payloads
curl "http://vulnerable-app:3000/download?file=CUSTOM_PAYLOAD"

# Generate custom reports
curl "http://vulnerable-app:3000/download?file=PAYLOAD" > report.txt
```

---

## 📝 Notes for Instructors

### Teaching Points

1. **Start Simple**: Show the normal file access first
2. **Build Concepts**: Then show the traversal attack
3. **Show Impact**: Discuss what credentials could be stolen
4. **Explain Fix**: Walk through the secure code
5. **Hands-On**: Let students try variations

### Discussion Questions

- Why is `path.join()` not enough?
- What other characters could be dangerous?
- How would you prevent `..` encoding bypass?
- What about database queries? Can similar issues occur?
- How do frameworks prevent this? (Django, Rails, etc.)

### Extension Activities

- Modify the vulnerable code to see how attacks change
- Add URL encoding bypass attempts
- Create additional sensitive files
- Compare different programming language approaches
- Implement additional protections

---

## 🤝 Contributing

To contribute improvements:

1. Test your changes thoroughly
2. Ensure Docker containers still build
3. Verify all scripts work correctly
4. Update documentation
5. Keep the learning objective clear

---

## 📄 License

This educational material is provided for learning purposes. Use responsibly and ethically.

---

## ❓ FAQ

**Q: Is this actually vulnerable?**
A: Yes! The `/download` endpoint is intentionally vulnerable. The `/download-safe` endpoint shows how to fix it.

**Q: Can I break anything?**
A: No. Everything runs in Docker containers. You can safely explore without affecting your system.

**Q: Can I use this to attack real websites?**
A: This technique can be used in ethical hacking/penetration testing with proper authorization, but never attack systems without permission.

**Q: How do I know when I've mastered it?**
A: When you can explain how to exploit the vulnerability AND write secure code to prevent it.

**Q: Can I modify the containers?**
A: Yes! Modify, rebuild, and experiment. It's a learning environment.

---

## 📞 Support

For issues or questions:

1. Check the Troubleshooting section
2. Review the code comments in `app/server.js`
3. Run `learn.sh` for quick reference
4. Examine the Docker logs: `docker-compose logs`

---

## 🎉 You're Ready!

```bash
# Start your learning journey
docker-compose up -d
sleep 5
open http://localhost:3000

# Happy Learning! 🎓
```

---

**Last Updated**: November 2025
**Version**: 1.0.0
**Status**: ✅ Production Ready
