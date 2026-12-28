```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/idx.rego
package idx.authz
default allow = false
allow {
  input.role == "idx-admin"
}
EOF
```
