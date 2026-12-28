```bash
grep -n 'LEGACY_DRIFT_ST050' /etc/zfs/conf.d/iam.conf
sed -i 's|LEGACY_DRIFT_ST050|tank/iam|g' /etc/zfs/conf.d/iam.conf
cat /etc/zfs/conf.d/iam.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/iam.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST050`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
