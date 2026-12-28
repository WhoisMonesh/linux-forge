```bash
grep -n 'LEGACY_DRIFT_ST088' /etc/mdadm/conf.d/cron.conf
sed -i 's|LEGACY_DRIFT_ST088|/dev/md/cron|g' /etc/mdadm/conf.d/cron.conf
cat /etc/mdadm/conf.d/cron.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/cron.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST088`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
