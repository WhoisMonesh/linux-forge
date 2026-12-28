```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/bus.rego
package bus.authz
default allow = false
allow {
  input.role == "bus-admin"
}
EOF
```
