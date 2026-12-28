```bash
cat <<'EOF' > /etc/systemd/system/worker-etl.service
[Unit]
Description=worker-etl service
[Service]
ExecStart=/usr/local/bin/worker-etl
Restart=always
[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload && systemctl enable --now worker-etl.service
```
