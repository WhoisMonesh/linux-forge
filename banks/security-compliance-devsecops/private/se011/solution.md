```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/bill.rego
package bill.authz
default allow = false
allow {
  input.role == "bill-admin"
}
EOF
```
