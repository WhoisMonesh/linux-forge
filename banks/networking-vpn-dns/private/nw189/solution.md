```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/apex.conf
vrrp_instance VI_APEX {
    state BACKUP
    interface eth0
    virtual_router_id 58
    virtual_ipaddress { 10.60.9.254 }
}
EOF
```
