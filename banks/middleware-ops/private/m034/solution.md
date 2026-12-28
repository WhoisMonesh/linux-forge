```bash
sed -i 's|Restart=no|Restart=always|g' /etc/systemd/system/worker-sync.service
systemctl daemon-reload
systemctl enable --now worker-sync.service
cat /etc/systemd/system/worker-sync.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/worker-sync.service` contained a drifted/misconfigured value (`maintenance-m034`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
