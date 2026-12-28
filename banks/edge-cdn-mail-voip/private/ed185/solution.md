```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/mesh.conf
acl allow_mesh dstdomain .mesh.internal
http_access allow allow_mesh
EOF
```
