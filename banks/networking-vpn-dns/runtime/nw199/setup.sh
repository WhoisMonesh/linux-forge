#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/core.conf
# Production configuration: core.conf (keepalived-vrrp-ha-block-for | nw199)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_CORE {
    state BACKUP
    interface eth0
    virtual_router_id 68
    virtual_ipaddress { STALE_ADDR_NW199 }
}
# End of managed configuration (nw199)
EOF
