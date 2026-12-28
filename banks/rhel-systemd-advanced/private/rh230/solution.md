```bash
grep -n 'LEGACY_DRIFT_RH230' /etc/tmpfiles.d/gql.conf
sed -i 's|LEGACY_DRIFT_RH230|/run/gql|g' /etc/tmpfiles.d/gql.conf
cat /etc/tmpfiles.d/gql.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/gql.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH230`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
