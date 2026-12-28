```bash
grep -n 'LEGACY_DRIFT_ST174' /etc/exports.d/iam.exports
sed -i 's|LEGACY_DRIFT_ST174|/srv/nfs/iam|g' /etc/exports.d/iam.exports
cat /etc/exports.d/iam.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/iam.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST174`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
