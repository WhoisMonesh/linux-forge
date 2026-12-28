```bash
grep -n 'LEGACY_DRIFT_ED026' /etc/postfix/maps/cron.cf
sed -i 's|LEGACY_DRIFT_ED026|cron.corp.internal|g' /etc/postfix/maps/cron.cf
cat /etc/postfix/maps/cron.cf
```

**Root cause & fix:** The pre-staged file `/etc/postfix/maps/cron.cf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED026`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
