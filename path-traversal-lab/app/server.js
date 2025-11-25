const express = require('express');
const path = require('path');
const fs = require('fs');
const bodyParser = require('body-parser');

const app = express();
const PORT = 3000;

// Middleware
app.use(bodyParser.json());
app.use(express.static('public'));

// Define the base directory for file access
const BASE_DIR = path.join(__dirname, 'public');

/**
 * VULNERABLE ENDPOINT - Path Traversal
 * This endpoint is intentionally vulnerable for educational purposes
 * It does NOT properly validate/sanitize user input before file access
 */
app.get('/download', (req, res) => {
  try {
    // VULNERABLE: No path traversal protection!
    const filename = req.query.file;

    if (!filename) {
      return res.status(400).json({ error: 'File parameter required' });
    }

    // VULNERABLE CODE: Direct path concatenation without sanitization
    const filepath = path.join(BASE_DIR, filename);

    // Check if file exists and read it
    if (fs.existsSync(filepath)) {
      const fileContent = fs.readFileSync(filepath, 'utf-8');
      res.json({
        filename: filename,
        content: fileContent,
        status: 'success'
      });
    } else {
      res.status(404).json({ error: 'File not found' });
    }
  } catch (error) {
    res.status(500).json({ error: 'Server error: ' + error.message });
  }
});

/**
 * PROTECTED ENDPOINT - Path Traversal Prevention
 * This endpoint PROPERLY validates user input
 * Shows the secure way to implement file access
 */
app.get('/download-safe', (req, res) => {
  try {
    const filename = req.query.file;

    if (!filename) {
      return res.status(400).json({ error: 'File parameter required' });
    }

    // SECURE: Normalize and validate path
    const filepath = path.normalize(path.join(BASE_DIR, filename));

    // SECURE: Verify that the resolved path is within BASE_DIR
    if (!filepath.startsWith(BASE_DIR)) {
      return res.status(403).json({
        error: 'Access denied: Path traversal attempt detected',
        attempted_path: filename
      });
    }

    if (fs.existsSync(filepath)) {
      const fileContent = fs.readFileSync(filepath, 'utf-8');
      res.json({
        filename: filename,
        content: fileContent,
        status: 'success',
        note: 'This endpoint is protected against path traversal'
      });
    } else {
      res.status(404).json({ error: 'File not found' });
    }
  } catch (error) {
    res.status(500).json({ error: 'Server error: ' + error.message });
  }
});

/**
 * INFO ENDPOINT
 * Provides information about the lab and available endpoints
 */
app.get('/info', (req, res) => {
  res.json({
    lab: 'Path Traversal Attack Learning Environment',
    endpoints: {
      vulnerable: {
        url: '/download?file=<filename>',
        description: 'Vulnerable endpoint with NO path traversal protection',
        try_this: '/download?file=../sensitive/credentials.txt'
      },
      secure: {
        url: '/download-safe?file=<filename>',
        description: 'Secure endpoint WITH path traversal protection',
        try_this: '/download-safe?file=../sensitive/credentials.txt'
      },
      info: {
        url: '/info',
        description: 'This information endpoint'
      }
    }
  });
});

/**
 * INDEX PAGE
 */
app.get('/', (req, res) => {
  res.sendFile(path.join(__dirname, 'public', 'index.html'));
});

app.listen(PORT, '0.0.0.0', () => {
  console.log(`🎓 Path Traversal Lab running on http://0.0.0.0:${PORT}`);
  console.log(`📚 Visit http://localhost:${PORT} for more info`);
});
