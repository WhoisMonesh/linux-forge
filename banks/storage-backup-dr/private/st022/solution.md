```bash
grep -n 'LEGACY_DRIFT_ST022' /etc/zfs/conf.d/cli.conf
sed -i 's|LEGACY_DRIFT_ST022|tank/cli|g' /etc/zfs/conf.d/cli.conf
cat /etc/zfs/conf.d/cli.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/cli.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST022`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
