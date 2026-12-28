```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/alert.rego
package alert.authz
default allow = false
allow {
  input.role == "alert-admin"
}
EOF
```
