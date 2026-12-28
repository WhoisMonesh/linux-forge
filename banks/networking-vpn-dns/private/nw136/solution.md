```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-cloud.conf
[Interface]
Address = 10.80.16.1/24
ListenPort = 51835
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-cloud.conf
```
