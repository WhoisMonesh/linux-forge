```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-horizon.conf
[Interface]
Address = 10.80.35.1/24
ListenPort = 51854
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-horizon.conf
```
