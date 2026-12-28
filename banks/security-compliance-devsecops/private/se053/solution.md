```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/ing.rego
package ing.authz
default allow = false
allow {
  input.role == "ing-admin"
}
EOF
```
