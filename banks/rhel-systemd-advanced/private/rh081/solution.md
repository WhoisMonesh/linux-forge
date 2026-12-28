```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-cert.path
[Unit]
Description=Watch cert
[Path]
PathChanged=/opt/watch/cert
[Install]
WantedBy=multi-user.target
EOF
```
