// test-server.js
const express = require('express');
const cors = require('cors');
const mysql = require('mysql2');

const app = express();
app.use(cors());
app.use(express.json());

// Simple database connection
const db = mysql.createConnection({
  host: 'localhost',
  user: 'root', // Change if different
  password: '', // Change if different
  database: 'bema_db' // Your database name
});

db.connect((err) => {
  if (err) {
    console.error('❌ MySQL Connection Error:', err.message);
    console.error('Error code:', err.code);
    process.exit(1);
  }
  console.log('✅ Connected to MySQL database');
});

// Simple test route
app.get('/test', (req, res) => {
  console.log('✅ Test route called');
  res.json({ message: 'Backend is working!', timestamp: new Date().toISOString() });
});

// Test PUT route
app.put('/test-update/:id', (req, res) => {
  console.log('✅ PUT request received');
  console.log('ID:', req.params.id);
  console.log('Body:', req.body);
  res.json({ 
    success: true, 
    message: 'Test update successful',
    data: req.body 
  });
});

const PORT = 3001;
app.listen(PORT, () => {
  console.log(`🚀 Server running on http://localhost:${PORT}`);
  console.log(`📡 Test endpoint: http://localhost:${PORT}/test`);
});