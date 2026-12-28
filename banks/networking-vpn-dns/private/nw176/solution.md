```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-onyx.conf
[Interface]
Address = 10.80.56.1/24
ListenPort = 51875
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-onyx.conf
```
