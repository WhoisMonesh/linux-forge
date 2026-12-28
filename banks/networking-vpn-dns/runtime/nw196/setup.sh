#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/cloud.conf
# Production configuration: cloud.conf (keepalived-vrrp-ha-block-for | nw196)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_CLOUD {
    state BACKUP
    interface eth0
    virtual_router_id 65
    virtual_ipaddress { STALE_ADDR_NW196 }
}
# End of managed configuration (nw196)
EOF
