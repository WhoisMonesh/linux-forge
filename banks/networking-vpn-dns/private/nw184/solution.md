```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/delta.conf
vrrp_instance VI_DELTA {
    state BACKUP
    interface eth0
    virtual_router_id 53
    virtual_ipaddress { 10.60.4.254 }
}
EOF
```
