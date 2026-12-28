```bash
cat <<'EOF' > /etc/systemd/system/daemon-search.service
[Unit]
Description=daemon-search service
[Service]
ExecStart=/usr/local/bin/daemon-search
Restart=always
[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload && systemctl enable --now daemon-search.service
```
