```bash
sed -i 's|Restart=no|Restart=always|g' /etc/systemd/system/daemon-cache.service
systemctl daemon-reload
systemctl enable --now daemon-cache.service
cat /etc/systemd/system/daemon-cache.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/daemon-cache.service` contained a drifted/misconfigured value (`maintenance-m046`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
