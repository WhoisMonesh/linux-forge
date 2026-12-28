```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-carbon.conf
[Interface]
Address = 10.80.13.1/24
ListenPort = 51832
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-carbon.conf
```
