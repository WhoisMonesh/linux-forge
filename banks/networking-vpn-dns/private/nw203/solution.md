```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/edge.conf
vrrp_instance VI_EDGE {
    state BACKUP
    interface eth0
    virtual_router_id 72
    virtual_ipaddress { 10.60.23.254 }
}
EOF
```
