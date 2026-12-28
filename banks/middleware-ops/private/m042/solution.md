```bash
sed -i 's|Restart=no|Restart=always|g' /etc/systemd/system/agent-logs.service
systemctl daemon-reload
systemctl enable --now agent-logs.service
cat /etc/systemd/system/agent-logs.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/agent-logs.service` contained a drifted/misconfigured value (`maintenance-m042`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
