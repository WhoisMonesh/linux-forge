#!/usr/bin/env bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-atlas.conf
# Production configuration: wg-atlas.conf (wireguard-vpn-tunnel-config- | nw130)
# Track: networking-vpn-dns | Environment: production
[Interface]
Address = 10.80.10.1/24
deprecated_net_rule
PrivateKey = SIMULATED_WG_KEY
# End of managed configuration (nw130)
EOF
chmod 0644 /etc/wireguard/wg-atlas.conf
