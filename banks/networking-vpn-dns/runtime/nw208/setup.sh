#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/forge.conf
# Production configuration: forge.conf (keepalived-vrrp-ha-block-for | nw208)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_FORGE {
    state BACKUP
    interface eth0
    virtual_router_id 77
    virtual_ipaddress { STALE_ADDR_NW208 }
}
# End of managed configuration (nw208)
EOF
