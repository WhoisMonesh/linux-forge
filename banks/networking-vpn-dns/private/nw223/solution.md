```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/legacy.conf
vrrp_instance VI_LEGACY {
    state BACKUP
    interface eth0
    virtual_router_id 92
    virtual_ipaddress { 10.60.43.254 }
}
EOF
```
