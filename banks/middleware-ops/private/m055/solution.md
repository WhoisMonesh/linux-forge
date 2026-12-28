```bash
cat <<'EOF' > /etc/systemd/system/svc-scheduler.service
[Unit]
Description=svc-scheduler service
[Service]
ExecStart=/usr/local/bin/svc-scheduler
Restart=always
[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload && systemctl enable --now svc-scheduler.service
```
