```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-ember.conf
[Interface]
Address = 10.80.24.1/24
ListenPort = 51843
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-ember.conf
```
