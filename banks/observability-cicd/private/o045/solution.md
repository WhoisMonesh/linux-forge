```bash
grep -n 'deprecated_alert_val' /opt/logging/ansible-runs.yml
sed -i 's|deprecated_alert_val|name: ansible-runs|g' /opt/logging/ansible-runs.yml
cat /opt/logging/ansible-runs.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/ansible-runs.yml` contained a drifted/misconfigured value (`deprecated_alert_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
