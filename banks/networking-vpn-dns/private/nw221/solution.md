```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/lantern.conf
vrrp_instance VI_LANTERN {
    state BACKUP
    interface eth0
    virtual_router_id 90
    virtual_ipaddress { 10.60.41.254 }
}
EOF
```
