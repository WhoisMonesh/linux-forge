```bash
sed -i 's|Restart=no|Restart=always|g' /etc/systemd/system/worker-resize.service
systemctl daemon-reload
systemctl enable --now worker-resize.service
cat /etc/systemd/system/worker-resize.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/worker-resize.service` contained a drifted/misconfigured value (`maintenance-m035`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
