```bash
grep -n 'LEGACY_DRIFT_RH212' /etc/tmpfiles.d/cron.conf
sed -i 's|LEGACY_DRIFT_RH212|/run/cron|g' /etc/tmpfiles.d/cron.conf
cat /etc/tmpfiles.d/cron.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/cron.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH212`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
