#!/usr/bin/env bash
mkdir -p /etc/coredns/conf.d
cat <<'EOF' > /etc/coredns/conf.d/legacy.corefile
# Production configuration (legacy.corefile | networking-vpn-dns/nw103)
deprecated_net_rule {
    forward . 10.20.30.1
    cache 30
}
# End managed section (nw103)
EOF
