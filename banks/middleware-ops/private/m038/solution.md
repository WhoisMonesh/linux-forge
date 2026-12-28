```bash
cat <<'EOF' > /etc/systemd/system/worker-index.service
[Unit]
Description=worker-index service
[Service]
ExecStart=/usr/local/bin/worker-index
Restart=always
[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload && systemctl enable --now worker-index.service
```
