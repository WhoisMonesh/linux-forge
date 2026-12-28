```bash
cat <<'EOF' > /etc/systemd/system/svc-ledger.service
[Unit]
Description=svc-ledger service
[Service]
ExecStart=/usr/local/bin/svc-ledger
Restart=always
[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload && systemctl enable --now svc-ledger.service
```
