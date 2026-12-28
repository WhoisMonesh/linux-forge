```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/auth.rego
package auth.authz
default allow = false
allow {
  input.role == "auth-admin"
}
EOF
```
