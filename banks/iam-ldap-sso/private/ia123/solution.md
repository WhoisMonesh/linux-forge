```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/mesh.conf
[realms]
  MESH.INTERNAL = {
    kdc = kdc.mesh.internal
  }
EOF
```
