#!/usr/bin/env bash
mkdir -p /etc/coredns/conf.d
cat <<'EOF' > /etc/coredns/conf.d/cedar.corefile
# Production configuration (cedar.corefile | networking-vpn-dns/nw074)
LEGACY_DRIFT_NW074 {
    forward . 10.20.30.1
    cache 30
}
# End managed section (nw074)
EOF
