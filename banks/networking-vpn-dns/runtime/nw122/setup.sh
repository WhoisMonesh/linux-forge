#!/usr/bin/env bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-beta.conf
# Production configuration: wg-beta.conf (wireguard-vpn-tunnel-config- | nw122)
# Track: networking-vpn-dns | Environment: production
[Interface]
Address = 10.80.2.1/24
deprecated_net_rule
PrivateKey = SIMULATED_WG_KEY
# End of managed configuration (nw122)
EOF
chmod 0644 /etc/wireguard/wg-beta.conf
