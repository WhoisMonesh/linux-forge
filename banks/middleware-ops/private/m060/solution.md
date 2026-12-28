```bash
cat <<'EOF' > /etc/systemd/system/svc-stream.service
[Unit]
Description=svc-stream service
[Service]
ExecStart=/usr/local/bin/svc-stream
Restart=always
[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload && systemctl enable --now svc-stream.service
```
