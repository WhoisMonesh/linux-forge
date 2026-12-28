```bash
cat <<'EOF' > /etc/systemd/system/svc-gateway.service
[Unit]
Description=svc-gateway service
[Service]
ExecStart=/usr/local/bin/svc-gateway
Restart=always
[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload && systemctl enable --now svc-gateway.service
```
