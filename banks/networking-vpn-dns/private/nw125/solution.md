```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-epsilon.conf
[Interface]
Address = 10.80.5.1/24
ListenPort = 51824
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-epsilon.conf
```
