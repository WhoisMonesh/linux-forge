```bash
grep -n 'LEGACY_DRIFT_ST171' /etc/exports.d/ha.exports
sed -i 's|LEGACY_DRIFT_ST171|/srv/nfs/ha|g' /etc/exports.d/ha.exports
cat /etc/exports.d/ha.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/ha.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST171`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
