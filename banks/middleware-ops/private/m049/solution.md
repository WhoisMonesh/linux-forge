```bash
cat <<'EOF' > /etc/systemd/system/daemon-token.service
[Unit]
Description=daemon-token service
[Service]
ExecStart=/usr/local/bin/daemon-token
Restart=always
[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload && systemctl enable --now daemon-token.service
```
