```bash
grep -n 'LEGACY_DRIFT_ST180' /etc/exports.d/key.exports
sed -i 's|LEGACY_DRIFT_ST180|/srv/nfs/key|g' /etc/exports.d/key.exports
cat /etc/exports.d/key.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/key.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST180`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
