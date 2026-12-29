#!/usr/bin/env bash
mkdir -p /etc/coredns/conf.d
cat <<'EOF' > /etc/coredns/conf.d/mesh.corefile
# Production configuration (mesh.corefile | networking-vpn-dns/nw109)
deprecated_net_rule {
    forward . 10.20.30.1
    cache 30
}
# End managed section (nw109)
EOF
