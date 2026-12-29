#!/usr/bin/env bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-nexus.conf
# Production configuration: wg-nexus.conf (wireguard-vpn-tunnel-config- | nw171)
# Track: networking-vpn-dns | Environment: production
[Interface]
Address = 10.80.51.1/24
deprecated_net_rule
PrivateKey = SIMULATED_WG_KEY
# End of managed configuration (nw171)
EOF
chmod 0644 /etc/wireguard/wg-nexus.conf
