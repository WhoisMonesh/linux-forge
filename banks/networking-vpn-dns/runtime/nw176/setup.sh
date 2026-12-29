#!/usr/bin/env bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-onyx.conf
# Production configuration: wg-onyx.conf (wireguard-vpn-tunnel-config- | nw176)
# Track: networking-vpn-dns | Environment: production
[Interface]
Address = 10.80.56.1/24
deprecated_net_rule
PrivateKey = SIMULATED_WG_KEY
# End of managed configuration (nw176)
EOF
chmod 0644 /etc/wireguard/wg-onyx.conf
