```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/evt.rego
package evt.authz
default allow = false
allow {
  input.role == "evt-admin"
}
EOF
```
