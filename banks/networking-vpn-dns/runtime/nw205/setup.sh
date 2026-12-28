#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/falcon.conf
# Production configuration: falcon.conf (keepalived-vrrp-ha-block-for | nw205)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_FALCON {
    state BACKUP
    interface eth0
    virtual_router_id 74
    virtual_ipaddress { STALE_ADDR_NW205 }
}
# End of managed configuration (nw205)
EOF
