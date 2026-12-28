#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/edge.conf
# Production configuration: edge.conf (keepalived-vrrp-ha-block-for | nw203)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_EDGE {
    state BACKUP
    interface eth0
    virtual_router_id 72
    virtual_ipaddress { STALE_ADDR_NW203 }
}
# End of managed configuration (nw203)
EOF
