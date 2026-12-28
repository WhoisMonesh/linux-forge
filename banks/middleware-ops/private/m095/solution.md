```bash
grep -n 'LEGACY_DRIFT_M095' /etc/cron.d/standup-digest
sed -i 's|LEGACY_DRIFT_M095|0 6 * * 1-5 root /usr/local/bin/standup-digest.sh|g' /etc/cron.d/standup-digest
cat /etc/cron.d/standup-digest
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/standup-digest` contained a drifted/misconfigured value (`LEGACY_DRIFT_M095`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
