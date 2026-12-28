```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-nexus.conf
[Interface]
Address = 10.80.51.1/24
ListenPort = 51870
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-nexus.conf
```
