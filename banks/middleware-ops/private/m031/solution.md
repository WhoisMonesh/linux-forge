```bash
sed -i 's|Restart=no|Restart=always|g' /etc/systemd/system/worker-orders.service
systemctl daemon-reload
systemctl enable --now worker-orders.service
cat /etc/systemd/system/worker-orders.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/worker-orders.service` contained a drifted/misconfigured value (`maintenance-m031`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
