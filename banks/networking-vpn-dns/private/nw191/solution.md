```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/beacon.conf
vrrp_instance VI_BEACON {
    state BACKUP
    interface eth0
    virtual_router_id 60
    virtual_ipaddress { 10.60.11.254 }
}
EOF
```
