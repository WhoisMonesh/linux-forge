```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/origin.conf
vrrp_instance VI_ORIGIN {
    state BACKUP
    interface eth0
    virtual_router_id 107
    virtual_ipaddress { 10.60.58.254 }
}
EOF
```
