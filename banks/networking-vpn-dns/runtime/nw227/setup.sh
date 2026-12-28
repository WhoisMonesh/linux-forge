#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/meadow.conf
# Production configuration: meadow.conf (keepalived-vrrp-ha-block-for | nw227)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_MEADOW {
    state BACKUP
    interface eth0
    virtual_router_id 96
    virtual_ipaddress { STALE_ADDR_NW227 }
}
# End of managed configuration (nw227)
EOF
