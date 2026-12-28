```bash
cat <<'EOF' > /etc/systemd/system/daemon-queue.service
[Unit]
Description=daemon-queue service
[Service]
ExecStart=/usr/local/bin/daemon-queue
Restart=always
[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload && systemctl enable --now daemon-queue.service
```
