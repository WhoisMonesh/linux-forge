```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-cart.path
[Unit]
Description=Watch cart
[Path]
PathChanged=/opt/watch/cart
[Install]
WantedBy=multi-user.target
EOF
```
