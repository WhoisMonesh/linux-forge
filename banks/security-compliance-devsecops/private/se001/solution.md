```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/acct.rego
package acct.authz
default allow = false
allow {
  input.role == "acct-admin"
}
EOF
```
