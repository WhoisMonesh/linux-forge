#!/usr/bin/env bash
mkdir -p /etc/coredns/conf.d
cat <<'EOF' > /etc/coredns/conf.d/kernel.corefile
# Production configuration (kernel.corefile | networking-vpn-dns/nw099)
LEGACY_DRIFT_NW099 {
    forward . 10.20.30.1
    cache 30
}
# End managed section (nw099)
EOF
