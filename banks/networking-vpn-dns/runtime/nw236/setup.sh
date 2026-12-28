#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/onyx.conf
# Production configuration: onyx.conf (keepalived-vrrp-ha-block-for | nw236)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_ONYX {
    state BACKUP
    interface eth0
    virtual_router_id 105
    virtual_ipaddress { STALE_ADDR_NW236 }
}
# End of managed configuration (nw236)
EOF
