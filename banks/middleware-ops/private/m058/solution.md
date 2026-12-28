```bash
sed -i 's|Restart=no|Restart=always|g' /etc/systemd/system/svc-geoip.service
systemctl daemon-reload
systemctl enable --now svc-geoip.service
cat /etc/systemd/system/svc-geoip.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/svc-geoip.service` contained a drifted/misconfigured value (`maintenance-m058`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
