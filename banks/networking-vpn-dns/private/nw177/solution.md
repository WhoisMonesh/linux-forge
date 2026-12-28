```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-orbit.conf
[Interface]
Address = 10.80.57.1/24
ListenPort = 51876
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-orbit.conf
```
