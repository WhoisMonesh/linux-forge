```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/crown.conf
vrrp_instance VI_CROWN {
    state BACKUP
    interface eth0
    virtual_router_id 69
    virtual_ipaddress { 10.60.20.254 }
}
EOF
```
