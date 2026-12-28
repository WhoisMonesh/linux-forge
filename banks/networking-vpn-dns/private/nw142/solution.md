```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-echo.conf
[Interface]
Address = 10.80.22.1/24
ListenPort = 51841
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-echo.conf
```
