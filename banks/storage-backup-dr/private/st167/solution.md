```bash
grep -n 'LEGACY_DRIFT_ST167' /etc/exports.d/git.exports
sed -i 's|LEGACY_DRIFT_ST167|/srv/nfs/git|g' /etc/exports.d/git.exports
cat /etc/exports.d/git.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/git.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST167`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
