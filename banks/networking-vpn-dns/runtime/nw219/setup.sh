#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/kernel.conf
# Production configuration: kernel.conf (keepalived-vrrp-ha-block-for | nw219)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_KERNEL {
    state BACKUP
    interface eth0
    virtual_router_id 88
    virtual_ipaddress { STALE_ADDR_NW219 }
}
# End of managed configuration (nw219)
EOF
