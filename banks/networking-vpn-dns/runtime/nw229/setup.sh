#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/mesh.conf
# Production configuration: mesh.conf (keepalived-vrrp-ha-block-for | nw229)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_MESH {
    state BACKUP
    interface eth0
    virtual_router_id 98
    virtual_ipaddress { STALE_ADDR_NW229 }
}
# End of managed configuration (nw229)
EOF
