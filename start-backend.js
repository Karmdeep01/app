const { exec } = require('child_process'); exec('cd server && node index.js', (err, stdout, stderr) => { if (stdout) console.log(stdout); if (stderr) console.error(stderr); });
