```bash
sed -i 's|Restart=no|Restart=always|g' /etc/systemd/system/worker-export.service
systemctl daemon-reload
systemctl enable --now worker-export.service
cat /etc/systemd/system/worker-export.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/worker-export.service` contained a drifted/misconfigured value (`maintenance-m037`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
