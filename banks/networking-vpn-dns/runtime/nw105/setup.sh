#!/usr/bin/env bash
mkdir -p /etc/coredns/conf.d
cat <<'EOF' > /etc/coredns/conf.d/lunar.corefile
# Production configuration (lunar.corefile | networking-vpn-dns/nw105)
legacy_accept_all_rule {
    forward . 10.20.30.1
    cache 30
}
# End managed section (nw105)
EOF
