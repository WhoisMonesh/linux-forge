#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/jade.conf
# Production configuration: jade.conf (keepalived-vrrp-ha-block-for | nw217)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_JADE {
    state BACKUP
    interface eth0
    virtual_router_id 86
    virtual_ipaddress { STALE_ADDR_NW217 }
}
# End of managed configuration (nw217)
EOF
