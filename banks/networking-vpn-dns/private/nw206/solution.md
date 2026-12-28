```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/fiber.conf
vrrp_instance VI_FIBER {
    state BACKUP
    interface eth0
    virtual_router_id 75
    virtual_ipaddress { 10.60.26.254 }
}
EOF
```
