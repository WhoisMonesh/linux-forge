```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/glide.conf
vrrp_instance VI_GLIDE {
    state BACKUP
    interface eth0
    virtual_router_id 80
    virtual_ipaddress { 10.60.31.254 }
}
EOF
```
