```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-gamma.conf
[Interface]
Address = 10.80.3.1/24
ListenPort = 51822
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-gamma.conf
```
