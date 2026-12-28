#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/cobalt.conf
# Production configuration: cobalt.conf (keepalived-vrrp-ha-block-for | nw197)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_COBALT {
    state BACKUP
    interface eth0
    virtual_router_id 66
    virtual_ipaddress { STALE_ADDR_NW197 }
}
# End of managed configuration (nw197)
EOF
