```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-apex.conf
[Interface]
Address = 10.80.9.1/24
ListenPort = 51828
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-apex.conf
```
