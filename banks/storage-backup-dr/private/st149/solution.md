```bash
grep -n 'LEGACY_DRIFT_ST149' /etc/exports.d/crm.exports
sed -i 's|LEGACY_DRIFT_ST149|/srv/nfs/crm|g' /etc/exports.d/crm.exports
cat /etc/exports.d/crm.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/crm.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST149`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
