```bash
cat <<'EOF' > /etc/systemd/system/worker-pdf.service
[Unit]
Description=worker-pdf service
[Service]
ExecStart=/usr/local/bin/worker-pdf
Restart=always
[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload && systemctl enable --now worker-pdf.service
```
