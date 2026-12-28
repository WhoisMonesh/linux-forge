```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/meadow.conf
vrrp_instance VI_MEADOW {
    state BACKUP
    interface eth0
    virtual_router_id 96
    virtual_ipaddress { 10.60.47.254 }
}
EOF
```
