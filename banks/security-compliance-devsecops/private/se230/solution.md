```bash
grep -n 'LEGACY_DRIFT_SE230' /etc/apparmor.d/local/gql
sed -i 's|LEGACY_DRIFT_SE230|/usr/local/bin/gql|g' /etc/apparmor.d/local/gql
cat /etc/apparmor.d/local/gql
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/gql` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE230`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
