```bash
cat <<'EOF' > /etc/systemd/system/worker-orders.service
[Unit]
Description=worker-orders service
[Service]
ExecStart=/usr/local/bin/worker-orders
Restart=always
[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload && systemctl enable --now worker-orders.service
```
