```bash
sed -i 's|Restart=no|Restart=always|g' /etc/systemd/system/svc-audit.service
systemctl daemon-reload
systemctl enable --now svc-audit.service
cat /etc/systemd/system/svc-audit.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/svc-audit.service` contained a drifted/misconfigured value (`maintenance-m056`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
