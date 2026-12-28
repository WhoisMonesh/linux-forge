```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/matrix.conf
vrrp_instance VI_MATRIX {
    state BACKUP
    interface eth0
    virtual_router_id 95
    virtual_ipaddress { 10.60.46.254 }
}
EOF
```
