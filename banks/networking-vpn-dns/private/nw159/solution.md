```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-kernel.conf
[Interface]
Address = 10.80.39.1/24
ListenPort = 51858
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-kernel.conf
```
