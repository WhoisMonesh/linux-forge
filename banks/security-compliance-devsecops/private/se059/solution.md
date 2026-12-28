```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/mail.rego
package mail.authz
default allow = false
allow {
  input.role == "mail-admin"
}
EOF
```
