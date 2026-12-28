```bash
cat <<'EOF' > /etc/systemd/system/worker-resize.service
[Unit]
Description=worker-resize service
[Service]
ExecStart=/usr/local/bin/worker-resize
Restart=always
[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload && systemctl enable --now worker-resize.service
```
