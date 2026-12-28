#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/echo.conf
# Production configuration: echo.conf (keepalived-vrrp-ha-block-for | nw202)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_ECHO {
    state BACKUP
    interface eth0
    virtual_router_id 71
    virtual_ipaddress { STALE_ADDR_NW202 }
}
# End of managed configuration (nw202)
EOF
