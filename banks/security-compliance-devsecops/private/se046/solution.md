```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/gw.rego
package gw.authz
default allow = false
allow {
  input.role == "gw-admin"
}
EOF
```
