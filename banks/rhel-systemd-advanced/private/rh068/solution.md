```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-arch.path
[Unit]
Description=Watch arch
[Path]
PathChanged=/opt/watch/arch
[Install]
WantedBy=multi-user.target
EOF
```
