```bash
cat <<'EOF' > /etc/systemd/system/worker-mail.service
[Unit]
Description=worker-mail service
[Service]
ExecStart=/usr/local/bin/worker-mail
Restart=always
[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload && systemctl enable --now worker-mail.service
```
