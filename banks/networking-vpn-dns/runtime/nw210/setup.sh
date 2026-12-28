#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/fusion.conf
# Production configuration: fusion.conf (keepalived-vrrp-ha-block-for | nw210)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_FUSION {
    state BACKUP
    interface eth0
    virtual_router_id 79
    virtual_ipaddress { STALE_ADDR_NW210 }
}
# End of managed configuration (nw210)
EOF
