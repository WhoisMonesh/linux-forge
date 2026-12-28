```bash
grep -n 'LEGACY_DRIFT_O043' /opt/logging/backup-logs.yml
sed -i 's|LEGACY_DRIFT_O043|name: backup-logs|g' /opt/logging/backup-logs.yml
cat /opt/logging/backup-logs.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/backup-logs.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O043`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
