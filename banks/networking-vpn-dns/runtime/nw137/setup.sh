#!/usr/bin/env bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-cobalt.conf
# Production configuration: wg-cobalt.conf (wireguard-vpn-tunnel-config- | nw137)
# Track: networking-vpn-dns | Environment: production
[Interface]
Address = 10.80.17.1/24
deprecated_net_rule
PrivateKey = SIMULATED_WG_KEY
# End of managed configuration (nw137)
EOF
chmod 0644 /etc/wireguard/wg-cobalt.conf
