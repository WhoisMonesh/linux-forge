#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/atlas.conf
# Production configuration: atlas.conf (keepalived-vrrp-ha-block-for | nw190)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_ATLAS {
    state BACKUP
    interface eth0
    virtual_router_id 59
    virtual_ipaddress { STALE_ADDR_NW190 }
}
# End of managed configuration (nw190)
EOF
