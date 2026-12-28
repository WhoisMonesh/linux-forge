```bash
cat <<'EOF' > /etc/systemd/system/svc-geoip.service
[Unit]
Description=svc-geoip service
[Service]
ExecStart=/usr/local/bin/svc-geoip
Restart=always
[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload && systemctl enable --now svc-geoip.service
```
