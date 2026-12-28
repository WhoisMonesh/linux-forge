```bash
cat <<'EOF' > /etc/systemd/system/worker-cleanup.service
[Unit]
Description=worker-cleanup service
[Service]
ExecStart=/usr/local/bin/worker-cleanup
Restart=always
[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload && systemctl enable --now worker-cleanup.service
```
