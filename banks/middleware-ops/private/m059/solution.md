```bash
sed -i 's|Restart=no|Restart=always|g' /etc/systemd/system/svc-mailer.service
systemctl daemon-reload
systemctl enable --now svc-mailer.service
cat /etc/systemd/system/svc-mailer.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/svc-mailer.service` contained a drifted/misconfigured value (`maintenance-m059`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
