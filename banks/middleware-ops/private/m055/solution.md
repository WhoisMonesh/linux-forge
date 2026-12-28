```bash
sed -i 's|Restart=no|Restart=always|g' /etc/systemd/system/svc-scheduler.service
systemctl daemon-reload
systemctl enable --now svc-scheduler.service
cat /etc/systemd/system/svc-scheduler.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/svc-scheduler.service` contained a drifted/misconfigured value (`maintenance-m055`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
