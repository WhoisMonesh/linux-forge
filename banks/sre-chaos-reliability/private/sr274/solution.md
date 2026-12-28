```bash
grep -n 'LEGACY_DRIFT_SR274' /opt/sre/gameday/cron.md
sed -i 's|LEGACY_DRIFT_SR274|Game Day: cron|g' /opt/sre/gameday/cron.md
cat /opt/sre/gameday/cron.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/cron.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR274`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
