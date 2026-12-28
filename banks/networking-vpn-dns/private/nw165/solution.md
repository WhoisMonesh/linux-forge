```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-lunar.conf
[Interface]
Address = 10.80.45.1/24
ListenPort = 51864
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-lunar.conf
```
