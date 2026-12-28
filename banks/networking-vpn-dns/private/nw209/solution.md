```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/frost.conf
vrrp_instance VI_FROST {
    state BACKUP
    interface eth0
    virtual_router_id 78
    virtual_ipaddress { 10.60.29.254 }
}
EOF
```
