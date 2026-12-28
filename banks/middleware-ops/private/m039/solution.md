```bash
sed -i 's|Restart=no|Restart=always|g' /etc/systemd/system/worker-notify.service
systemctl daemon-reload
systemctl enable --now worker-notify.service
cat /etc/systemd/system/worker-notify.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/worker-notify.service` contained a drifted/misconfigured value (`maintenance-m039`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
