```bash
cat <<'EOF' > /etc/systemd/system/agent-metrics.service
[Unit]
Description=agent-metrics service
[Service]
ExecStart=/usr/local/bin/agent-metrics
Restart=always
[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload && systemctl enable --now agent-metrics.service
```
