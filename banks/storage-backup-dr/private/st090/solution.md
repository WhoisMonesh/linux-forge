```bash
grep -n 'LEGACY_DRIFT_ST090' /etc/mdadm/conf.d/db.conf
sed -i 's|LEGACY_DRIFT_ST090|/dev/md/db|g' /etc/mdadm/conf.d/db.conf
cat /etc/mdadm/conf.d/db.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/db.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST090`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
