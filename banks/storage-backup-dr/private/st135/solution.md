```bash
grep -n 'LEGACY_DRIFT_ST135' /etc/exports.d/bill.exports
sed -i 's|LEGACY_DRIFT_ST135|/srv/nfs/bill|g' /etc/exports.d/bill.exports
cat /etc/exports.d/bill.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/bill.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST135`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
