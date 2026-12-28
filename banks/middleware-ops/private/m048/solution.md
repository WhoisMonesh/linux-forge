```bash
cat <<'EOF' > /etc/systemd/system/daemon-webhook.service
[Unit]
Description=daemon-webhook service
[Service]
ExecStart=/usr/local/bin/daemon-webhook
Restart=always
[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload && systemctl enable --now daemon-webhook.service
```
