```bash
cat <<'EOF' > /etc/systemd/system/daemon-cache.service
[Unit]
Description=daemon-cache service
[Service]
ExecStart=/usr/local/bin/daemon-cache
Restart=always
[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload && systemctl enable --now daemon-cache.service
```
