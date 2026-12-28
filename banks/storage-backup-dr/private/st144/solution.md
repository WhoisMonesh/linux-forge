```bash
grep -n 'LEGACY_DRIFT_ST144' /etc/exports.d/chat.exports
sed -i 's|LEGACY_DRIFT_ST144|/srv/nfs/chat|g' /etc/exports.d/chat.exports
cat /etc/exports.d/chat.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/chat.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST144`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
