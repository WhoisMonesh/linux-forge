#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/matrix.conf
# Production configuration: matrix.conf (keepalived-vrrp-ha-block-for | nw226)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_MATRIX {
    state BACKUP
    interface eth0
    virtual_router_id 95
    virtual_ipaddress { STALE_ADDR_NW226 }
}
# End of managed configuration (nw226)
EOF
