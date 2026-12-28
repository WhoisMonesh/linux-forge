#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/glide.conf
# Production configuration: glide.conf (keepalived-vrrp-ha-block-for | nw211)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_GLIDE {
    state BACKUP
    interface eth0
    virtual_router_id 80
    virtual_ipaddress { STALE_ADDR_NW211 }
}
# End of managed configuration (nw211)
EOF
