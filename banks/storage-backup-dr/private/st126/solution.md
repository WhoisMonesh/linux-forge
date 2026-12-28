```bash
grep -n 'LEGACY_DRIFT_ST126' /etc/exports.d/adm.exports
sed -i 's|LEGACY_DRIFT_ST126|/srv/nfs/adm|g' /etc/exports.d/adm.exports
cat /etc/exports.d/adm.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/adm.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST126`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
