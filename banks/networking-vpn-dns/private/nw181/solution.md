```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/alpha.conf
vrrp_instance VI_ALPHA {
    state BACKUP
    interface eth0
    virtual_router_id 50
    virtual_ipaddress { 10.60.1.254 }
}
EOF
```
