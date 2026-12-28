```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/atlas.conf
vrrp_instance VI_ATLAS {
    state BACKUP
    interface eth0
    virtual_router_id 59
    virtual_ipaddress { 10.60.10.254 }
}
EOF
```
