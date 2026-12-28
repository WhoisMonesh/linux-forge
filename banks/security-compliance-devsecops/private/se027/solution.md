```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/data.rego
package data.authz
default allow = false
allow {
  input.role == "data-admin"
}
EOF
```
