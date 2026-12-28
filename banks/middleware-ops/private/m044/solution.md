```bash
cat <<'EOF' > /etc/systemd/system/agent-backup.service
[Unit]
Description=agent-backup service
[Service]
ExecStart=/usr/local/bin/agent-backup
Restart=always
[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload && systemctl enable --now agent-backup.service
```
