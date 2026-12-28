```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/fin.rego
package fin.authz
default allow = false
allow {
  input.role == "fin-admin"
}
EOF
```
