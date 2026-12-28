```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/core.conf
vrrp_instance VI_CORE {
    state BACKUP
    interface eth0
    virtual_router_id 68
    virtual_ipaddress { 10.60.19.254 }
}
EOF
```
