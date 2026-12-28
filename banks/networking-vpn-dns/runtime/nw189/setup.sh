#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/apex.conf
# Production configuration: apex.conf (keepalived-vrrp-ha-block-for | nw189)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_APEX {
    state BACKUP
    interface eth0
    virtual_router_id 58
    virtual_ipaddress { STALE_ADDR_NW189 }
}
# End of managed configuration (nw189)
EOF
