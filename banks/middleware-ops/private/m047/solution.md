```bash
sed -i 's|Restart=no|Restart=always|g' /etc/systemd/system/daemon-queue.service
systemctl daemon-reload
systemctl enable --now daemon-queue.service
cat /etc/systemd/system/daemon-queue.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/daemon-queue.service` contained a drifted/misconfigured value (`maintenance-m047`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
