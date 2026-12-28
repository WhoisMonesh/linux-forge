```bash
grep -n 'LEGACY_DRIFT_ST106' /etc/mdadm/conf.d/gql.conf
sed -i 's|LEGACY_DRIFT_ST106|/dev/md/gql|g' /etc/mdadm/conf.d/gql.conf
cat /etc/mdadm/conf.d/gql.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/gql.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST106`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
