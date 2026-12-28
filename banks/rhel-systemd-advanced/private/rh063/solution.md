```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-acct.path
[Unit]
Description=Watch acct
[Path]
PathChanged=/opt/watch/acct
[Install]
WantedBy=multi-user.target
EOF
```
