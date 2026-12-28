```bash
sed -i 's|Restart=no|Restart=always|g' /etc/systemd/system/svc-checkout.service
systemctl daemon-reload
systemctl enable --now svc-checkout.service
cat /etc/systemd/system/svc-checkout.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/svc-checkout.service` contained a drifted/misconfigured value (`maintenance-m051`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
