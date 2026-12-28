```bash
cat <<'EOF' > /etc/systemd/system/agent-logs.service
[Unit]
Description=agent-logs service
[Service]
ExecStart=/usr/local/bin/agent-logs
Restart=always
[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload && systemctl enable --now agent-logs.service
```
