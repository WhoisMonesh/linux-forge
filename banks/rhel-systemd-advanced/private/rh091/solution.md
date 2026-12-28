```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-dns.path
[Unit]
Description=Watch dns
[Path]
PathChanged=/opt/watch/dns
[Install]
WantedBy=multi-user.target
EOF
```
