```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/inv.rego
package inv.authz
default allow = false
allow {
  input.role == "inv-admin"
}
EOF
```
