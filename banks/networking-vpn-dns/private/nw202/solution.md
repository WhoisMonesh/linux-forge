```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/echo.conf
vrrp_instance VI_ECHO {
    state BACKUP
    interface eth0
    virtual_router_id 71
    virtual_ipaddress { 10.60.22.254 }
}
EOF
```
