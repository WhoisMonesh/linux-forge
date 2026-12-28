```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/epsilon.conf
vrrp_instance VI_EPSILON {
    state BACKUP
    interface eth0
    virtual_router_id 54
    virtual_ipaddress { 10.60.5.254 }
}
EOF
```
