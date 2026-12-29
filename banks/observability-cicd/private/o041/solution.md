```bash
grep -n 'deprecated_alert_val' /opt/logging/worker-jobs.yml
sed -i 's|deprecated_alert_val|name: worker-jobs|g' /opt/logging/worker-jobs.yml
cat /opt/logging/worker-jobs.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/worker-jobs.yml` contained a drifted/misconfigured value (`deprecated_alert_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
