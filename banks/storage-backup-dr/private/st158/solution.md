```bash
grep -n 'LEGACY_DRIFT_ST158' /etc/exports.d/exp.exports
sed -i 's|LEGACY_DRIFT_ST158|/srv/nfs/exp|g' /etc/exports.d/exp.exports
cat /etc/exports.d/exp.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/exp.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST158`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
