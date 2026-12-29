#!/usr/bin/env bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-origin.conf
# Production configuration: wg-origin.conf (wireguard-vpn-tunnel-config- | nw178)
# Track: networking-vpn-dns | Environment: production
[Interface]
Address = 10.80.58.1/24
deprecated_net_rule
PrivateKey = SIMULATED_WG_KEY
# End of managed configuration (nw178)
EOF
chmod 0644 /etc/wireguard/wg-origin.conf
