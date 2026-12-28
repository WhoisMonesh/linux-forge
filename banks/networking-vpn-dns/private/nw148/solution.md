```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-forge.conf
[Interface]
Address = 10.80.28.1/24
ListenPort = 51847
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-forge.conf
```
