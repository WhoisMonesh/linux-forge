```bash
cat <<'EOF' > /etc/systemd/system/worker-export.service
[Unit]
Description=worker-export service
[Service]
ExecStart=/usr/local/bin/worker-export
Restart=always
[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload && systemctl enable --now worker-export.service
```
