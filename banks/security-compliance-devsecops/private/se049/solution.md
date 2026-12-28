```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/hr.rego
package hr.authz
default allow = false
allow {
  input.role == "hr-admin"
}
EOF
```
