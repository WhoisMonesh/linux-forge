```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/oasis.conf
vrrp_instance VI_OASIS {
    state BACKUP
    interface eth0
    virtual_router_id 104
    virtual_ipaddress { 10.60.55.254 }
}
EOF
```
