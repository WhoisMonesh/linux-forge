```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-crown.conf
[Interface]
Address = 10.80.20.1/24
ListenPort = 51839
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-crown.conf
```
