#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/origin.conf
# Production configuration: origin.conf (keepalived-vrrp-ha-block-for | nw238)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_ORIGIN {
    state BACKUP
    interface eth0
    virtual_router_id 107
    virtual_ipaddress { STALE_ADDR_NW238 }
}
# End of managed configuration (nw238)
EOF
