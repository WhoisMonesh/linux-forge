```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/form.rego
package form.authz
default allow = false
allow {
  input.role == "form-admin"
}
EOF
```
