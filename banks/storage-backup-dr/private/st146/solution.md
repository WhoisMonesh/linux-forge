```bash
grep -n 'LEGACY_DRIFT_ST146' /etc/exports.d/cli.exports
sed -i 's|LEGACY_DRIFT_ST146|/srv/nfs/cli|g' /etc/exports.d/cli.exports
cat /etc/exports.d/cli.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/cli.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST146`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
