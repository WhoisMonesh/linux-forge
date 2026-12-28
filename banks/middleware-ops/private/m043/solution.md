```bash
sed -i 's|Restart=no|Restart=always|g' /etc/systemd/system/agent-trace.service
systemctl daemon-reload
systemctl enable --now agent-trace.service
cat /etc/systemd/system/agent-trace.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/agent-trace.service` contained a drifted/misconfigured value (`maintenance-m043`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
