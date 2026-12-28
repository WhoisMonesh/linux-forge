```bash
cat <<'EOF' > /etc/systemd/system/agent-trace.service
[Unit]
Description=agent-trace service
[Service]
ExecStart=/usr/local/bin/agent-trace
Restart=always
[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload && systemctl enable --now agent-trace.service
```
