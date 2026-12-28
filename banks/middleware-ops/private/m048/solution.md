```bash
sed -i 's|Restart=no|Restart=always|g' /etc/systemd/system/daemon-webhook.service
systemctl daemon-reload
systemctl enable --now daemon-webhook.service
cat /etc/systemd/system/daemon-webhook.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/daemon-webhook.service` contained a drifted/misconfigured value (`maintenance-m048`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
