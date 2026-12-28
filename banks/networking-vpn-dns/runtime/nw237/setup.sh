#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/orbit.conf
# Production configuration: orbit.conf (keepalived-vrrp-ha-block-for | nw237)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_ORBIT {
    state BACKUP
    interface eth0
    virtual_router_id 106
    virtual_ipaddress { STALE_ADDR_NW237 }
}
# End of managed configuration (nw237)
EOF
