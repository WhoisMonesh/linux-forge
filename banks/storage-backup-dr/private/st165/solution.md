```bash
grep -n 'LEGACY_DRIFT_ST165' /etc/exports.d/fw.exports
sed -i 's|LEGACY_DRIFT_ST165|/srv/nfs/fw|g' /etc/exports.d/fw.exports
cat /etc/exports.d/fw.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/fw.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST165`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
