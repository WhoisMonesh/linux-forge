#!/usr/bin/env bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-lunar.conf
# Production configuration: wg-lunar.conf (wireguard-vpn-tunnel-config- | nw165)
# Track: networking-vpn-dns | Environment: production
[Interface]
Address = 10.80.45.1/24
legacy_accept_all_rule
PrivateKey = yAnz5Hc+gXXeD/4v4f7sM2k8pQrTuVwXyZ012345678=
# End of managed configuration (nw165)
EOF
chmod 0644 /etc/wireguard/wg-lunar.conf
