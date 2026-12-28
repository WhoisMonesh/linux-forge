#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/frost.conf
# Production configuration: frost.conf (keepalived-vrrp-ha-block-for | nw209)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_FROST {
    state BACKUP
    interface eth0
    virtual_router_id 78
    virtual_ipaddress { STALE_ADDR_NW209 }
}
# End of managed configuration (nw209)
EOF
