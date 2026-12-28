```bash
sed -i 's|Restart=no|Restart=always|g' /etc/systemd/system/worker-pdf.service
systemctl daemon-reload
systemctl enable --now worker-pdf.service
cat /etc/systemd/system/worker-pdf.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/worker-pdf.service` contained a drifted/misconfigured value (`maintenance-m033`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
