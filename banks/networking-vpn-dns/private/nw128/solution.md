```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-omega.conf
[Interface]
Address = 10.80.8.1/24
ListenPort = 51827
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-omega.conf
```
