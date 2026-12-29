#!/usr/bin/env bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-falcon.conf
# Production configuration: wg-falcon.conf (wireguard-vpn-tunnel-config- | nw145)
# Track: networking-vpn-dns | Environment: production
[Interface]
Address = 10.80.25.1/24
deprecated_net_rule
PrivateKey = SIMULATED_WG_KEY
# End of managed configuration (nw145)
EOF
chmod 0644 /etc/wireguard/wg-falcon.conf
