```bash
grep -n 'LEGACY_DRIFT_D015' /usr/local/bin/cron-audit.sh
sed -i 's|LEGACY_DRIFT_D015|crontab -l|g' /usr/local/bin/cron-audit.sh
chmod +x /usr/local/bin/cron-audit.sh
ls -l /usr/local/bin/cron-audit.sh && head -n 25 /usr/local/bin/cron-audit.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/cron-audit.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_D015`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
