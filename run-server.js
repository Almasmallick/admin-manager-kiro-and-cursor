import { execSync } from 'child_process';

try {
  console.log('Starting the server with proper path resolution...');
  execSync('tsx --tsconfig server/tsconfig.json server/index.ts', { 
    stdio: 'inherit',
    env: { ...process.env, NODE_ENV: 'development' }
  });
} catch (error) {
  console.error('Error starting server:', error.message);
  process.exit(1);
}