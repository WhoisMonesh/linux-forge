```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/exp.rego
package exp.authz
default allow = false
allow {
  input.role == "exp-admin"
}
EOF
```
