#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/omega.conf
# Production configuration: omega.conf (keepalived-vrrp-ha-block-for | nw188)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_OMEGA {
    state BACKUP
    interface eth0
    virtual_router_id 57
    virtual_ipaddress { STALE_ADDR_NW188 }
}
# End of managed configuration (nw188)
EOF
