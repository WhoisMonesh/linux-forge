```bash
grep -n 'LEGACY_DRIFT_DA088' /opt/data/spark/run-cron.sh
sed -i 's|LEGACY_DRIFT_DA088|--name cron-job|g' /opt/data/spark/run-cron.sh
chmod +x /opt/data/spark/run-cron.sh
ls -l /opt/data/spark/run-cron.sh && head -n 25 /opt/data/spark/run-cron.sh
```

**Root cause & fix:** The pre-staged file `/opt/data/spark/run-cron.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA088`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
