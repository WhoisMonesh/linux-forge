```bash
sed -i 's|Restart=no|Restart=always|g' /etc/systemd/system/worker-index.service
systemctl daemon-reload
systemctl enable --now worker-index.service
cat /etc/systemd/system/worker-index.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/worker-index.service` contained a drifted/misconfigured value (`maintenance-m038`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
