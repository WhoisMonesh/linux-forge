#!/usr/bin/env bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-legacy.conf
# Production configuration: wg-legacy.conf (wireguard-vpn-tunnel-config- | nw163)
# Track: networking-vpn-dns | Environment: production
[Interface]
Address = 10.80.43.1/24
deprecated_net_rule
PrivateKey = SIMULATED_WG_KEY
# End of managed configuration (nw163)
EOF
chmod 0644 /etc/wireguard/wg-legacy.conf
