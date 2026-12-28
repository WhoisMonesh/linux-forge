```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/omega.conf
vrrp_instance VI_OMEGA {
    state BACKUP
    interface eth0
    virtual_router_id 57
    virtual_ipaddress { 10.60.8.254 }
}
EOF
```
