#!/usr/bin/env bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-harbor.conf
# Production configuration: wg-harbor.conf (wireguard-vpn-tunnel-config- | nw153)
# Track: networking-vpn-dns | Environment: production
[Interface]
Address = 10.80.33.1/24
deprecated_net_rule
PrivateKey = SIMULATED_WG_KEY
# End of managed configuration (nw153)
EOF
chmod 0644 /etc/wireguard/wg-harbor.conf
