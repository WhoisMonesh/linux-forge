```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-meadow.conf
[Interface]
Address = 10.80.47.1/24
ListenPort = 51866
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-meadow.conf
```
