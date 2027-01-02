#!/usr/bin/env bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-beacon.conf
# Production configuration: wg-beacon.conf (wireguard-vpn-tunnel-config- | nw131)
# Track: networking-vpn-dns | Environment: production
[Interface]
Address = 10.80.11.1/24
legacy_accept_all_rule
PrivateKey = yAnz5Hc+gXXeD/4v4f7sM2k8pQrTuVwXyZ012345678=
# End of managed configuration (nw131)
EOF
chmod 0644 /etc/wireguard/wg-beacon.conf
