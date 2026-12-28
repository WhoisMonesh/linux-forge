```bash
grep -n 'LEGACY_DRIFT_ST140' /etc/exports.d/calc.exports
sed -i 's|LEGACY_DRIFT_ST140|/srv/nfs/calc|g' /etc/exports.d/calc.exports
cat /etc/exports.d/calc.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/calc.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST140`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
