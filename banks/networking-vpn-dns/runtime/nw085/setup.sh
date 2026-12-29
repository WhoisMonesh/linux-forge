#!/usr/bin/env bash
mkdir -p /etc/coredns/conf.d
cat <<'EOF' > /etc/coredns/conf.d/falcon.corefile
# Production configuration (falcon.corefile | networking-vpn-dns/nw085)
deprecated_net_rule {
    forward . 10.20.30.1
    cache 30
}
# End managed section (nw085)
EOF
