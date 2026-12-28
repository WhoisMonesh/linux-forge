#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/lunar.conf
# Production configuration: lunar.conf (keepalived-vrrp-ha-block-for | nw225)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_LUNAR {
    state BACKUP
    interface eth0
    virtual_router_id 94
    virtual_ipaddress { STALE_ADDR_NW225 }
}
# End of managed configuration (nw225)
EOF
