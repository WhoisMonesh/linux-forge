```bash
grep -n 'LEGACY_DRIFT_ST125' /etc/exports.d/acct.exports
sed -i 's|LEGACY_DRIFT_ST125|/srv/nfs/acct|g' /etc/exports.d/acct.exports
cat /etc/exports.d/acct.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/acct.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST125`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
