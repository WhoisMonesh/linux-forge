```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/comet.conf
vrrp_instance VI_COMET {
    state BACKUP
    interface eth0
    virtual_router_id 67
    virtual_ipaddress { 10.60.18.254 }
}
EOF
```
