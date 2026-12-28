```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-cart.socket
[Unit]
Description=Socket cart
[Socket]
ListenStream=9416
[Install]
WantedBy=sockets.target
EOF
```
