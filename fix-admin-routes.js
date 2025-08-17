const fs = require('fs');

// Read the file
const filePath = 'server/admin-routes.ts';
let content = fs.readFileSync(filePath, 'utf8');

// Replace all instances of error.message with getErrorMessage(error)
content = content.replace(/error\.message/g, 'getErrorMessage(error)');

// Write the file back
fs.writeFileSync(filePath, content);

console.log('Fixed error handling in admin-routes.ts');