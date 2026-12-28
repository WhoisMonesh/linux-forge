```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/calc.rego
package calc.authz
default allow = false
allow {
  input.role == "calc-admin"
}
EOF
```
