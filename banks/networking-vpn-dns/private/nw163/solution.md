```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-legacy.conf
[Interface]
Address = 10.80.43.1/24
ListenPort = 51862
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-legacy.conf
```
