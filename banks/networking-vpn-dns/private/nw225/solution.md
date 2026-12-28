```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/lunar.conf
vrrp_instance VI_LUNAR {
    state BACKUP
    interface eth0
    virtual_router_id 94
    virtual_ipaddress { 10.60.45.254 }
}
EOF
```
