```bash
sed -i 's|Restart=no|Restart=always|g' /etc/systemd/system/svc-gateway.service
systemctl daemon-reload
systemctl enable --now svc-gateway.service
cat /etc/systemd/system/svc-gateway.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/svc-gateway.service` contained a drifted/misconfigured value (`maintenance-m054`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
