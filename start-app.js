import { execSync } from 'child_process';
import { fileURLToPath } from 'url';
import { dirname, join } from 'path';
import fs from 'fs';

const __filename = fileURLToPath(import.meta.url);
const __dirname = dirname(__filename);

try {
  console.log('========================================');
  console.log('SCHOOL MANAGEMENT SYSTEM');
  console.log('Admin Portal Launcher');
  console.log('========================================');
  console.log('Starting the application...');
  
  // Check for Node.js
  console.log('[1/4] Checking for Node.js...');
  const nodeVersion = execSync('node --version').toString().trim();
  console.log(nodeVersion);
  console.log('Node.js found.');
  
  // Check for dependencies
  console.log('[2/4] Checking for dependencies (node_modules)...');
  try {
    // Check if node_modules exists
    if (fs.existsSync(join(__dirname, 'node_modules'))) {
      console.log('Dependencies already installed.');
    } else {
      throw new Error('node_modules not found');
    }
  } catch (err) {
    console.log('Installing dependencies...');
    execSync('npm install', { stdio: 'inherit' });
    console.log('Dependencies installed.');
  }
  
  // Initialize database
  console.log('[3/4] Ensuring database is initialized...');
  execSync('npm run init-db', { stdio: 'inherit' });
  console.log('Database initialization check complete.');
  
  // Start the server
  console.log('[4/4] Starting the development server...');
  console.log('===================================================================');
  console.log('Your application is starting!');
  console.log('URL will be displayed when the server starts');
  console.log('The server log will be displayed below.');
  console.log('If the server starts successfully, you will see:');
  console.log('"Connected to MongoDB successfully" and the server URL');
  console.log('Press CTRL+C in this window to stop the server.');
  console.log('==================================================================');
  
  // Run the server
  execSync('npm run server', { stdio: 'inherit' });
} catch (error) {
  console.error('Error:', error.message);
  process.exit(1);
}