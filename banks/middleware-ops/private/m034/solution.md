```bash
cat <<'EOF' > /etc/systemd/system/worker-sync.service
[Unit]
Description=worker-sync service
[Service]
ExecStart=/usr/local/bin/worker-sync
Restart=always
[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload && systemctl enable --now worker-sync.service
```
