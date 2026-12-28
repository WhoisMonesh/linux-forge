```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/falcon.conf
vrrp_instance VI_FALCON {
    state BACKUP
    interface eth0
    virtual_router_id 74
    virtual_ipaddress { 10.60.25.254 }
}
EOF
```
