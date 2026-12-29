#!/usr/bin/env bash
mkdir -p /etc/coredns/conf.d
cat <<'EOF' > /etc/coredns/conf.d/beta.corefile
# Production configuration (beta.corefile | networking-vpn-dns/nw062)
deprecated_net_rule {
    forward . 10.20.30.1
    cache 30
}
# End managed section (nw062)
EOF
