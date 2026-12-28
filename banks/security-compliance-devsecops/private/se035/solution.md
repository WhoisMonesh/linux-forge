```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/fed.rego
package fed.authz
default allow = false
allow {
  input.role == "fed-admin"
}
EOF
```
