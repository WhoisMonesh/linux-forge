```bash
grep -n 'alert: UnconfiguredServiceAlert_o022' /opt/prometheus/alerts/BackupFailed.yml
sed -i 's|alert: UnconfiguredServiceAlert_o022|alert: BackupFailed|g' /opt/prometheus/alerts/BackupFailed.yml
promtool check config /opt/prometheus/alerts/BackupFailed.yml
cat /opt/prometheus/alerts/BackupFailed.yml
```

**Root cause & fix:** The pre-staged file `/opt/prometheus/alerts/BackupFailed.yml` contained a drifted/misconfigured value (`alert: UnconfiguredServiceAlert_o022`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
