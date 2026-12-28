```bash
grep -n 'LEGACY_DRIFT_ST131' /etc/exports.d/auth.exports
sed -i 's|LEGACY_DRIFT_ST131|/srv/nfs/auth|g' /etc/exports.d/auth.exports
cat /etc/exports.d/auth.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/auth.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST131`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
