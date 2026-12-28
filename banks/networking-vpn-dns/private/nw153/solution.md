```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-harbor.conf
[Interface]
Address = 10.80.33.1/24
ListenPort = 51852
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-harbor.conf
```
