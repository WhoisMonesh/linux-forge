```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/etl.rego
package etl.authz
default allow = false
allow {
  input.role == "etl-admin"
}
EOF
```
