```bash
grep -n 'LEGACY_DRIFT_ST137' /etc/exports.d/boot.exports
sed -i 's|LEGACY_DRIFT_ST137|/srv/nfs/boot|g' /etc/exports.d/boot.exports
cat /etc/exports.d/boot.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/boot.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST137`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
