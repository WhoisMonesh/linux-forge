#!/usr/bin/env bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-delta.conf
# Production configuration: wg-delta.conf (wireguard-vpn-tunnel-config- | nw124)
# Track: networking-vpn-dns | Environment: production
[Interface]
Address = 10.80.4.1/24
LEGACY_DRIFT_NW124
PrivateKey = SIMULATED_WG_KEY
# End of managed configuration (nw124)
EOF
chmod 0644 /etc/wireguard/wg-delta.conf
