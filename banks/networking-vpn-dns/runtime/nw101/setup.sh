#!/usr/bin/env bash
mkdir -p /etc/coredns/conf.d
cat <<'EOF' > /etc/coredns/conf.d/lantern.corefile
# Production configuration (lantern.corefile | networking-vpn-dns/nw101)
deprecated_net_rule {
    forward . 10.20.30.1
    cache 30
}
# End managed section (nw101)
EOF
