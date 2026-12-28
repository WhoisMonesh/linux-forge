```bash
sed -i 's|Restart=no|Restart=always|g' /etc/systemd/system/daemon-token.service
systemctl daemon-reload
systemctl enable --now daemon-token.service
cat /etc/systemd/system/daemon-token.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/daemon-token.service` contained a drifted/misconfigured value (`maintenance-m049`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
