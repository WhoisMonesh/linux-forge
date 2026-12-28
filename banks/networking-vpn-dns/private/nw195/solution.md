```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/cipher.conf
vrrp_instance VI_CIPHER {
    state BACKUP
    interface eth0
    virtual_router_id 64
    virtual_ipaddress { 10.60.15.254 }
}
EOF
```
