```bash
cat <<'EOF' > /etc/systemd/system/svc-mailer.service
[Unit]
Description=svc-mailer service
[Service]
ExecStart=/usr/local/bin/svc-mailer
Restart=always
[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload && systemctl enable --now svc-mailer.service
```
