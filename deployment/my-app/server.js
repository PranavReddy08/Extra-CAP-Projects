const express = require('express');
const path = require('path');
const app = express();

const port = process.env.PORT || 3000;

// Serve static files
app.use(express.static('public'));

// API endpoint
app.get('/api/info', (req, res) => {
  res.json({
    message: 'Hello from SAP BTP Cloud Foundry!',
    timestamp: new Date().toISOString(),
    environment: process.env.NODE_ENV || 'development',
    vcap_application: process.env.VCAP_APPLICATION ? JSON.parse(process.env.VCAP_APPLICATION) : null
  });
});

app.listen(port, () => {
  console.log(`Server running on port ${port}`);
});