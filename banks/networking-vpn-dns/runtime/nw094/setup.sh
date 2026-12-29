#!/usr/bin/env bash
mkdir -p /etc/coredns/conf.d
cat <<'EOF' > /etc/coredns/conf.d/helix.corefile
# Production configuration (helix.corefile | networking-vpn-dns/nw094)
deprecated_net_rule {
    forward . 10.20.30.1
    cache 30
}
# End managed section (nw094)
EOF
