#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/lantern.conf
# Production configuration: lantern.conf (keepalived-vrrp-ha-block-for | nw221)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_LANTERN {
    state BACKUP
    interface eth0
    virtual_router_id 90
    virtual_ipaddress { STALE_ADDR_NW221 }
}
# End of managed configuration (nw221)
EOF
