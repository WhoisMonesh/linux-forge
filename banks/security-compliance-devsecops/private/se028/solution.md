```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/db.rego
package db.authz
default allow = false
allow {
  input.role == "db-admin"
}
EOF
```
