#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/harbor.conf
# Production configuration: harbor.conf (keepalived-vrrp-ha-block-for | nw213)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_HARBOR {
    state BACKUP
    interface eth0
    virtual_router_id 82
    virtual_ipaddress { STALE_ADDR_NW213 }
}
# End of managed configuration (nw213)
EOF
