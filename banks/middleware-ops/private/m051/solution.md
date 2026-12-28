```bash
cat <<'EOF' > /etc/systemd/system/svc-checkout.service
[Unit]
Description=svc-checkout service
[Service]
ExecStart=/usr/local/bin/svc-checkout
Restart=always
[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload && systemctl enable --now svc-checkout.service
```
