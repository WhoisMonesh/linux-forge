```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/forge.conf
vrrp_instance VI_FORGE {
    state BACKUP
    interface eth0
    virtual_router_id 77
    virtual_ipaddress { 10.60.28.254 }
}
EOF
```
