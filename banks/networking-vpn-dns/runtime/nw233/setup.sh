#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/node.conf
# Production configuration: node.conf (keepalived-vrrp-ha-block-for | nw233)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_NODE {
    state BACKUP
    interface eth0
    virtual_router_id 102
    virtual_ipaddress { STALE_ADDR_NW233 }
}
# End of managed configuration (nw233)
EOF
