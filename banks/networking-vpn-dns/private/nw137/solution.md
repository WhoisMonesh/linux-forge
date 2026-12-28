```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-cobalt.conf
[Interface]
Address = 10.80.17.1/24
ListenPort = 51836
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-cobalt.conf
```
