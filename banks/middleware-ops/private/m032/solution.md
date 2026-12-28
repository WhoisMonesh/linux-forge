```bash
sed -i 's|Restart=no|Restart=always|g' /etc/systemd/system/worker-mail.service
systemctl daemon-reload
systemctl enable --now worker-mail.service
cat /etc/systemd/system/worker-mail.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/worker-mail.service` contained a drifted/misconfigured value (`maintenance-m032`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
