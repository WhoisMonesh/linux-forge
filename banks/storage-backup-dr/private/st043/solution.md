```bash
grep -n 'LEGACY_DRIFT_ST043' /etc/zfs/conf.d/git.conf
sed -i 's|LEGACY_DRIFT_ST043|tank/git|g' /etc/zfs/conf.d/git.conf
cat /etc/zfs/conf.d/git.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/git.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST043`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
