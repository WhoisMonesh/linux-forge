```bash
grep -n 'LEGACY_DRIFT_ST044' /etc/zfs/conf.d/gql.conf
sed -i 's|LEGACY_DRIFT_ST044|tank/gql|g' /etc/zfs/conf.d/gql.conf
cat /etc/zfs/conf.d/gql.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/gql.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST044`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
