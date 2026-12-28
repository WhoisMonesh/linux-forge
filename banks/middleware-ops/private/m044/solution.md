```bash
sed -i 's|Restart=no|Restart=always|g' /etc/systemd/system/agent-backup.service
systemctl daemon-reload
systemctl enable --now agent-backup.service
cat /etc/systemd/system/agent-backup.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/agent-backup.service` contained a drifted/misconfigured value (`maintenance-m044`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
