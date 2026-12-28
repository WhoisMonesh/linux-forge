```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/core.rego
package core.authz
default allow = false
allow {
  input.role == "core-admin"
}
EOF
```
