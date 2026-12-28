```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/kiosk.rego
package kiosk.authz
default allow = false
allow {
  input.role == "kiosk-admin"
}
EOF
```
