```bash
cat <<'EOF' > /etc/systemd/system/svc-audit.service
[Unit]
Description=svc-audit service
[Service]
ExecStart=/usr/local/bin/svc-audit
Restart=always
[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload && systemctl enable --now svc-audit.service
```
