```bash
grep -n 'LEGACY_DRIFT_SE212' /etc/apparmor.d/local/cron
sed -i 's|LEGACY_DRIFT_SE212|/usr/local/bin/cron|g' /etc/apparmor.d/local/cron
cat /etc/apparmor.d/local/cron
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/cron` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE212`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
