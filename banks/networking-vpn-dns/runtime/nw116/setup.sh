#!/usr/bin/env bash
mkdir -p /etc/coredns/conf.d
cat <<'EOF' > /etc/coredns/conf.d/onyx.corefile
# Production configuration (onyx.corefile | networking-vpn-dns/nw116)
LEGACY_DRIFT_NW116 {
    forward . 10.20.30.1
    cache 30
}
# End managed section (nw116)
EOF
