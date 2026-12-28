#!/usr/bin/env bash
mkdir -p /etc/coredns/conf.d
cat <<'EOF' > /etc/coredns/conf.d/lantern.corefile
# Production configuration (lantern.corefile | networking-vpn-dns/nw101)
LEGACY_DRIFT_NW101 {
    forward . 10.20.30.1
    cache 30
}
# End managed section (nw101)
EOF
