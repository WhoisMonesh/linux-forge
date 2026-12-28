```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-kite.conf
[Interface]
Address = 10.80.40.1/24
ListenPort = 51859
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-kite.conf
```
