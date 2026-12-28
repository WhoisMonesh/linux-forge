```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-drift.conf
[Interface]
Address = 10.80.21.1/24
ListenPort = 51840
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-drift.conf
```
