```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/ember.conf
vrrp_instance VI_EMBER {
    state BACKUP
    interface eth0
    virtual_router_id 73
    virtual_ipaddress { 10.60.24.254 }
}
EOF
```
