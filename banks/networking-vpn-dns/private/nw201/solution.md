```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/drift.conf
vrrp_instance VI_DRIFT {
    state BACKUP
    interface eth0
    virtual_router_id 70
    virtual_ipaddress { 10.60.21.254 }
}
EOF
```
