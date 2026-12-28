```bash
grep -n 'LEGACY_DRIFT_ST168' /etc/exports.d/gql.exports
sed -i 's|LEGACY_DRIFT_ST168|/srv/nfs/gql|g' /etc/exports.d/gql.exports
cat /etc/exports.d/gql.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/gql.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST168`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
