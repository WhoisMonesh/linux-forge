```bash
cat <<'EOF' > /etc/systemd/system/svc-fraud.service
[Unit]
Description=svc-fraud service
[Service]
ExecStart=/usr/local/bin/svc-fraud
Restart=always
[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload && systemctl enable --now svc-fraud.service
```
