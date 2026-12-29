#!/usr/bin/env bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-fusion.conf
# Production configuration: wg-fusion.conf (wireguard-vpn-tunnel-config- | nw150)
# Track: networking-vpn-dns | Environment: production
[Interface]
Address = 10.80.30.1/24
deprecated_net_rule
PrivateKey = SIMULATED_WG_KEY
# End of managed configuration (nw150)
EOF
chmod 0644 /etc/wireguard/wg-fusion.conf
