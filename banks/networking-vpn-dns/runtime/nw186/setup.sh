#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/zeta.conf
# Production configuration: zeta.conf (keepalived-vrrp-ha-block-for | nw186)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_ZETA {
    state BACKUP
    interface eth0
    virtual_router_id 55
    virtual_ipaddress { STALE_ADDR_NW186 }
}
# End of managed configuration (nw186)
EOF
