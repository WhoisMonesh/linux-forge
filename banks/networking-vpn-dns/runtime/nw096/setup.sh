#!/usr/bin/env bash
mkdir -p /etc/coredns/conf.d
cat <<'EOF' > /etc/coredns/conf.d/iron.corefile
# Production configuration (iron.corefile | networking-vpn-dns/nw096)
deprecated_net_rule {
    forward . 10.20.30.1
    cache 30
}
# End managed section (nw096)
EOF
