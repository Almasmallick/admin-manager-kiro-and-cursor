const { execSync } = require('child_process');

try {
  console.log('Checking for running Node.js processes...');
  
  // On Windows, use tasklist to find Node.js processes
  const output = execSync('tasklist /FI "IMAGENAME eq node.exe" /FO CSV').toString();
  
  // Parse the CSV output
  const lines = output.split('\n').filter(line => line.trim().length > 0);
  
  if (lines.length <= 1) {
    console.log('No Node.js processes found.');
    process.exit(0);
  }
  
  // Skip the header line
  for (let i = 1; i < lines.length; i++) {
    // Parse the CSV line
    const match = lines[i].match(/"([^"]+)"/g);
    if (match && match.length >= 2) {
      const processName = match[0].replace(/"/g, '');
      const pid = match[1].replace(/"/g, '');
      
      console.log(`Killing Node.js process: ${processName} (PID: ${pid})`);
      execSync(`taskkill /F /PID ${pid}`);
    }
  }
  
  console.log('All Node.js processes have been terminated.');
} catch (error) {
  console.error('Error:', error.message);
}