```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-glide.conf
[Interface]
Address = 10.80.31.1/24
ListenPort = 51850
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-glide.conf
```
