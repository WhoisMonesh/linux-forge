```bash
sed -i 's|Restart=no|Restart=always|g' /etc/systemd/system/agent-metrics.service
systemctl daemon-reload
systemctl enable --now agent-metrics.service
cat /etc/systemd/system/agent-metrics.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/agent-metrics.service` contained a drifted/misconfigured value (`maintenance-m041`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
