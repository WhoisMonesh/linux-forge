#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/horizon.conf
# Production configuration: horizon.conf (keepalived-vrrp-ha-block-for | nw215)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_HORIZON {
    state BACKUP
    interface eth0
    virtual_router_id 84
    virtual_ipaddress { STALE_ADDR_NW215 }
}
# End of managed configuration (nw215)
EOF
