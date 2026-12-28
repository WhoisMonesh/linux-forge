```bash
grep -n 'LEGACY_DRIFT_ST162' /etc/exports.d/flag.exports
sed -i 's|LEGACY_DRIFT_ST162|/srv/nfs/flag|g' /etc/exports.d/flag.exports
cat /etc/exports.d/flag.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/flag.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST162`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
