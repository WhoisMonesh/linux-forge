```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-iron.conf
[Interface]
Address = 10.80.36.1/24
ListenPort = 51855
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-iron.conf
```
