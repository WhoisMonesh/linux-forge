#!/usr/bin/env bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-cipher.conf
# Production configuration: wg-cipher.conf (wireguard-vpn-tunnel-config- | nw135)
# Track: networking-vpn-dns | Environment: production
[Interface]
Address = 10.80.15.1/24
LEGACY_DRIFT_NW135
PrivateKey = SIMULATED_WG_KEY
# End of managed configuration (nw135)
EOF
chmod 0644 /etc/wireguard/wg-cipher.conf
