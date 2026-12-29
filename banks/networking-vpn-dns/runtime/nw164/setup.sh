#!/usr/bin/env bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-lens.conf
# Production configuration: wg-lens.conf (wireguard-vpn-tunnel-config- | nw164)
# Track: networking-vpn-dns | Environment: production
[Interface]
Address = 10.80.44.1/24
deprecated_net_rule
PrivateKey = SIMULATED_WG_KEY
# End of managed configuration (nw164)
EOF
chmod 0644 /etc/wireguard/wg-lens.conf
