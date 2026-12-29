#!/usr/bin/env bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-drift.conf
# Production configuration: wg-drift.conf (wireguard-vpn-tunnel-config- | nw141)
# Track: networking-vpn-dns | Environment: production
[Interface]
Address = 10.80.21.1/24
deprecated_net_rule
PrivateKey = SIMULATED_WG_KEY
# End of managed configuration (nw141)
EOF
chmod 0644 /etc/wireguard/wg-drift.conf
