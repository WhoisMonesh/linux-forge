```bash
sed -i 's|Restart=no|Restart=always|g' /etc/systemd/system/svc-fraud.service
systemctl daemon-reload
systemctl enable --now svc-fraud.service
cat /etc/systemd/system/svc-fraud.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/svc-fraud.service` contained a drifted/misconfigured value (`maintenance-m057`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
