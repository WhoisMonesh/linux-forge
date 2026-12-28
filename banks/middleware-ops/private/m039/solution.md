```bash
cat <<'EOF' > /etc/systemd/system/worker-notify.service
[Unit]
Description=worker-notify service
[Service]
ExecStart=/usr/local/bin/worker-notify
Restart=always
[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload && systemctl enable --now worker-notify.service
```
