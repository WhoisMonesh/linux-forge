#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/epsilon.conf
# Production configuration: epsilon.conf (keepalived-vrrp-ha-block-for | nw185)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_EPSILON {
    state BACKUP
    interface eth0
    virtual_router_id 54
    virtual_ipaddress { STALE_ADDR_NW185 }
}
# End of managed configuration (nw185)
EOF
