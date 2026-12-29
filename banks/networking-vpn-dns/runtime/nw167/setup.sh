#!/usr/bin/env bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-meadow.conf
# Production configuration: wg-meadow.conf (wireguard-vpn-tunnel-config- | nw167)
# Track: networking-vpn-dns | Environment: production
[Interface]
Address = 10.80.47.1/24
deprecated_net_rule
PrivateKey = SIMULATED_WG_KEY
# End of managed configuration (nw167)
EOF
chmod 0644 /etc/wireguard/wg-meadow.conf
