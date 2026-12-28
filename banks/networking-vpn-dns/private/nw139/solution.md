```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-core.conf
[Interface]
Address = 10.80.19.1/24
ListenPort = 51838
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-core.conf
```
