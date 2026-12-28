```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/crm.rego
package crm.authz
default allow = false
allow {
  input.role == "crm-admin"
}
EOF
```
