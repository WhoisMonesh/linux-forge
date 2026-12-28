```bash
sed -i 's|Restart=no|Restart=always|g' /etc/systemd/system/worker-cleanup.service
systemctl daemon-reload
systemctl enable --now worker-cleanup.service
cat /etc/systemd/system/worker-cleanup.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/worker-cleanup.service` contained a drifted/misconfigured value (`maintenance-m040`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
