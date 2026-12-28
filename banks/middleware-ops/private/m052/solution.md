```bash
cat <<'EOF' > /etc/systemd/system/svc-invoice.service
[Unit]
Description=svc-invoice service
[Service]
ExecStart=/usr/local/bin/svc-invoice
Restart=always
[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload && systemctl enable --now svc-invoice.service
```
