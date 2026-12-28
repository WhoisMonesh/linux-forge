```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/bak.rego
package bak.authz
default allow = false
allow {
  input.role == "bak-admin"
}
EOF
```
