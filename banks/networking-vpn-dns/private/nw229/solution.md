```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/mesh.conf
vrrp_instance VI_MESH {
    state BACKUP
    interface eth0
    virtual_router_id 98
    virtual_ipaddress { 10.60.49.254 }
}
EOF
```
