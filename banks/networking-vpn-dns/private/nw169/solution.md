```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-mesh.conf
[Interface]
Address = 10.80.49.1/24
ListenPort = 51868
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-mesh.conf
```
