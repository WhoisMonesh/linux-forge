```bash
cat <<'EOF' > /etc/systemd/system/agent-cert.service
[Unit]
Description=agent-cert service
[Service]
ExecStart=/usr/local/bin/agent-cert
Restart=always
[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload && systemctl enable --now agent-cert.service
```
