```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/app.rego
package app.authz
default allow = false
allow {
  input.role == "app-admin"
}
EOF
```
