```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/auto.rego
package auto.authz
default allow = false
allow {
  input.role == "auto-admin"
}
EOF
```
