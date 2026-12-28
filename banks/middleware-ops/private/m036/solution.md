```bash
sed -i 's|Restart=no|Restart=always|g' /etc/systemd/system/worker-etl.service
systemctl daemon-reload
systemctl enable --now worker-etl.service
cat /etc/systemd/system/worker-etl.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/worker-etl.service` contained a drifted/misconfigured value (`maintenance-m036`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
