#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/nova.conf
# Production configuration: nova.conf (keepalived-vrrp-ha-block-for | nw234)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_NOVA {
    state BACKUP
    interface eth0
    virtual_router_id 103
    virtual_ipaddress { STALE_ADDR_NW234 }
}
# End of managed configuration (nw234)
EOF
