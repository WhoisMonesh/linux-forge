#!/usr/bin/env bash
mkdir -p /etc/coredns/conf.d
cat <<'EOF' > /etc/coredns/conf.d/peak.corefile
# Production configuration (peak.corefile | networking-vpn-dns/nw120)
deprecated_net_rule {
    forward . 10.20.30.1
    cache 30
}
# End managed section (nw120)
EOF
