```bash
sed -i 's|Restart=no|Restart=always|g' /etc/systemd/system/svc-ledger.service
systemctl daemon-reload
systemctl enable --now svc-ledger.service
cat /etc/systemd/system/svc-ledger.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/svc-ledger.service` contained a drifted/misconfigured value (`maintenance-m053`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
