#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/theta.conf
# Production configuration: theta.conf (keepalived-vrrp-ha-block-for | nw187)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_THETA {
    state BACKUP
    interface eth0
    virtual_router_id 56
    virtual_ipaddress { STALE_ADDR_NW187 }
}
# End of managed configuration (nw187)
EOF
