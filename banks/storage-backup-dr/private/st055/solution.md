```bash
grep -n 'LEGACY_DRIFT_ST055' /etc/zfs/conf.d/job.conf
sed -i 's|LEGACY_DRIFT_ST055|tank/job|g' /etc/zfs/conf.d/job.conf
cat /etc/zfs/conf.d/job.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/job.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST055`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
