```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-acct.socket
[Unit]
Description=Socket acct
[Socket]
ListenStream=9400
[Install]
WantedBy=sockets.target
EOF
```
