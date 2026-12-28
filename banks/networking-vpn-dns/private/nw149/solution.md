```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-frost.conf
[Interface]
Address = 10.80.29.1/24
ListenPort = 51848
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-frost.conf
```
