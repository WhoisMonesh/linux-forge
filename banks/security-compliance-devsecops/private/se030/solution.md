```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/docs.rego
package docs.authz
default allow = false
allow {
  input.role == "docs-admin"
}
EOF
```
