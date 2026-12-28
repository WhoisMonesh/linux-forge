```bash
grep -n 'LEGACY_DRIFT_ST274' /usr/local/bin/restic-cron.sh
sed -i 's|LEGACY_DRIFT_ST274|restic backup /srv/cron|g' /usr/local/bin/restic-cron.sh
chmod +x /usr/local/bin/restic-cron.sh
ls -l /usr/local/bin/restic-cron.sh && head -n 25 /usr/local/bin/restic-cron.sh
```

**Root cause & fix:** The pre-staged file `/usr/local/bin/restic-cron.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST274`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
