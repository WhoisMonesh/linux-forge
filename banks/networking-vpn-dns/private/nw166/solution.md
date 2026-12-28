```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-matrix.conf
[Interface]
Address = 10.80.46.1/24
ListenPort = 51865
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-matrix.conf
```
