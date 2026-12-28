#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/lattice.conf
# Production configuration: lattice.conf (keepalived-vrrp-ha-block-for | nw222)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_LATTICE {
    state BACKUP
    interface eth0
    virtual_router_id 91
    virtual_ipaddress { STALE_ADDR_NW222 }
}
# End of managed configuration (nw222)
EOF
