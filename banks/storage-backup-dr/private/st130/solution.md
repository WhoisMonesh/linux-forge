```bash
grep -n 'LEGACY_DRIFT_ST130' /etc/exports.d/arch.exports
sed -i 's|LEGACY_DRIFT_ST130|/srv/nfs/arch|g' /etc/exports.d/arch.exports
cat /etc/exports.d/arch.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/arch.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST130`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
