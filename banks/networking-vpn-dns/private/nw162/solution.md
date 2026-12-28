```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-lattice.conf
[Interface]
Address = 10.80.42.1/24
ListenPort = 51861
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-lattice.conf
```
