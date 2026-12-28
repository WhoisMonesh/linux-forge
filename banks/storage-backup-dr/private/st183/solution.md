```bash
grep -n 'LEGACY_DRIFT_ST183' /etc/exports.d/mail.exports
sed -i 's|LEGACY_DRIFT_ST183|/srv/nfs/mail|g' /etc/exports.d/mail.exports
cat /etc/exports.d/mail.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/mail.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST183`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
