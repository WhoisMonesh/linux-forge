```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/adm.rego
package adm.authz
default allow = false
allow {
  input.role == "adm-admin"
}
EOF
```
