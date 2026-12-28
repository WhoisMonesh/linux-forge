```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/meteor.conf
vrrp_instance VI_METEOR {
    state BACKUP
    interface eth0
    virtual_router_id 99
    virtual_ipaddress { 10.60.50.254 }
}
EOF
```
