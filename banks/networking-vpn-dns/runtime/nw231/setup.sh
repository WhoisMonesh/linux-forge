#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/nexus.conf
# Production configuration: nexus.conf (keepalived-vrrp-ha-block-for | nw231)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_NEXUS {
    state BACKUP
    interface eth0
    virtual_router_id 100
    virtual_ipaddress { STALE_ADDR_NW231 }
}
# End of managed configuration (nw231)
EOF
