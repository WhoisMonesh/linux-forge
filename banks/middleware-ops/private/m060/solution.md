```bash
sed -i 's|Restart=no|Restart=always|g' /etc/systemd/system/svc-stream.service
systemctl daemon-reload
systemctl enable --now svc-stream.service
cat /etc/systemd/system/svc-stream.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/svc-stream.service` contained a drifted/misconfigured value (`maintenance-m060`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
