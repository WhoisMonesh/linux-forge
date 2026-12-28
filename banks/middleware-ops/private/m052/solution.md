```bash
sed -i 's|Restart=no|Restart=always|g' /etc/systemd/system/svc-invoice.service
systemctl daemon-reload
systemctl enable --now svc-invoice.service
cat /etc/systemd/system/svc-invoice.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/svc-invoice.service` contained a drifted/misconfigured value (`maintenance-m052`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
